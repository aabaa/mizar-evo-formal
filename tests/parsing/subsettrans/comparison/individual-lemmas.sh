# #60 R3. Sourced by imports.sh in the scratch package.
[[ $(cat "$W/processor.rev") = cfa83548dc72d28801ecbad4877794fb18fc4a76 ]]
export LC_ALL=C
format=indexed
C=$root/$P/comparison
mkdir -p "$W/fixed"
git -C "$root" archive ee847da5223de616b3cf008236d0e5589ee7c085 formal "$P" | tar -xC "$W/fixed"
F=$W/fixed/formal
S=$W/fixed/$P
parser=$F/source/parsing.miz
(cd "$F" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz source/syntax.miz "$D/")

both() {
  local id=$1 expected=$2 n=$3 path bin module count file rc out
  for path in local linked; do
    if [[ $path = local ]]; then
      bin=direct module=sample count=$n file=src/sample.miz
    else
      bin=imported module=source.parsing count=$((n+187)) file=src/source/parsing.miz
      if [[ $n = 1 ]]; then count=1; fi  # import-free reduction
    fi
    cat "$W/$path.head" "$W/body" > "$file"
    cp "$file" "$W/$id-$path.miz"
    if [[ $expected != success ]]; then
      if [[ $path = local ]]; then
        probe "$id-$path" "$bin" "$module" "$expected" "collected $count"
      else
        probe "$id-$path" "$bin" "$module" "$expected" "loaded $module" "collected $count"
      fi
      continue
    fi
    rc=0
    out=$W/$id-$path.out
    "$W/target/debug/$bin" "$module" indexed > "$out" 2> "$W/$id-$path.err" || rc=$?
    echo "$rc" > "$W/$id-$path.status"
    echo "$id-$path ($rc)"
    [[ $rc = 0 && ! -s $W/$id-$path.err ]]
    grep -Fxq "collected $count" "$out"
    if [[ $path = local ]]; then
      grep -Fxq "checked $count" "$out"
    else
      grep -Fxq "loaded $module" "$out"
      grep -q '^kernel 1 ' "$out"
      grep -Fxq 'registration views 0' "$out"
      grep -q "^$((count-1)) $module .*name=$4:" "$out"
    fi
    grep -Fq "name=$4:" "$out"
  done
}

compact() { tr -d '[:space:]'; }
control() {
  sed "$2" "$W/full" > "$W/body"
  if cmp -s "$W/full" "$W/body"; then exit 1; fi
  both "$side-$1" "$3" 25
}

for side in Left Right Get; do
  name=Pc$side
  op=pc_${side,,}
  lemmas=$C/${op}_lemmas.miz
  if [[ $side = Get ]]; then
    args='R, k'
    sed -n '8,10p;24,27p;213,217p' "$F/fol/syntax.miz" > "$W/local.head"
    head -5 "$parser" > "$W/linked.head"
    {
      sed -n '11,15p' "$S/singleton.miz"
      sed -n '102,105p' "$S/leaves.miz"
      cat "$S/comparison/pc_get.miz"
    } > "$W/joint"
  else
    args=z
    sed -n '8,14p;24,27p' "$F/fol/syntax.miz" > "$W/local.head"
    head -6 "$parser" > "$W/linked.head"
    {
      sed -n '5,30p' "$S/projections.miz"
      sed -n '11,21p;/^theorem PilotPairFields:/,/^end;$/p' "$S/singleton.miz"
      cat "$S/comparison/coordinates.miz"
    } > "$W/joint"
  fi

  # Compare E and the full expansion of U with O §16.6.1 at the frozen body.
  start=$(sed -n "/^  func ${name}Def:/=" "$parser")
  sed -n "$((start-2)),/^end;$/p" "$parser" > "$W/$side.definition"
  relation=$(sed '1,3d;$d;s/;$//' "$W/$side.definition")
  x=${relation//it/x}
  y=${relation//it/y}
  existence=$(sed -n "/^theorem ${name}Existence:/,/^proof$/p" "$lemmas" | sed '1d;$d')
  unique=$(sed -n "/^  private pred ${name}UniqueDef:/,/^end;$/p" "$lemmas" | sed '1d;$d;s/;$//')
  [[ $(compact <<< "$existence") = "$(compact <<< "for $args being set holds ex x being set st $x")" ]]
  [[ $(compact <<< "$unique") = "$(compact <<< "for x, y being set st ($x) & ($y) holds x = y")" ]]
  grep -Fxq "  for $args being set holds ${op}_unique($args)" "$lemmas"

  cat "$W/joint" "$lemmas" > "$W/proofs"
  sed "/^theorem ${name}Uniqueness:/,\$d" "$W/proofs" > "$W/body"
  both "$side-existence" success 23 "${name}Existence"
  cp "$W/proofs" "$W/body"
  both "$side-lemmas" success 24 "${name}Uniqueness"

  # Expand the predicate only in the last proof and its conclusion.
  {
    sed "/^theorem ${name}Uniqueness:/,\$d" "$W/proofs"
    echo "theorem ${name}Uniqueness:"
    echo "  for $args being set holds"
    echo "$unique"
    sed -n "/^theorem ${name}Uniqueness:/,\$p" "$lemmas" |
      sed "1,2d;s/by At, ${name}SolvedDef;/by At, ${name}SolvedDef, ${name}UniqueDef;/"
  } > "$W/body"
  both "$side-expanded" kernel.theorem.unproved 24

  sed "/^end;$/i\\  existence by ${name}Existence;\n  uniqueness by ${name}Uniqueness;" \
    "$W/$side.definition" > "$W/$side.cited"
  cat "$W/proofs" "$W/$side.cited" > "$W/full"
  cp "$W/full" "$W/body"
  both "$side-cited" kernel.definition.uniqueness 25
  {
    sed '/^  uniqueness by /,$d' "$W/full"
    cat <<MIZ
  uniqueness
  proof
    Law: (${op}_unique($args))
    proof
      thus thesis by ${name}Uniqueness;
    end;
    thus thesis by Law, ${name}UniqueDef;
  end;
end;
MIZ
  } > "$W/body"
  both "$side-unfold" kernel.definition.uniqueness 25
  {
    cat "$W/full"
    echo "theorem ${name}Use:"
    echo "  for $args being set holds"
    echo "${relation//it/$op($args)}"
    echo "  by ${name}Def;"
  } > "$W/body"
  both "$side-use" kernel.definition.uniqueness 26

  control omit-e '/^  existence by /d' kernel.definition.existence
  control omit-u '/^  uniqueness by /d' kernel.definition.uniqueness
  control swap '/^  existence by /s/Existence/Uniqueness/; /^  uniqueness by /s/Uniqueness/Existence/' kernel.definition.existence
  control no-joint "s/thus thesis by ${name}Obligations;/thus thesis;/" kernel.theorem.unproved
  for part in Existence Uniqueness; do
    control "damage-$part" "/^theorem $name$part:/,/^end;$/s/take [zk];/take fol_zero;/" kernel.theorem.unproved
  done
done

: > "$W/local.head"
: > "$W/linked.head"
cp "$C/quantified-guard.miz" "$W/body"
both projection kernel.theorem.unproved 1
sed 's/st z = z \&/st/' "$C/quantified-guard.miz" > "$W/body"
both direct-premise success 1 Project
sed 's/(ex a being set st a in z \& \([xy]\) in a)/\1 in z/g' "$C/quantified-guard.miz" > "$W/body"
both atomic-guard success 1 Project
(cd "$W" && sha256sum *.miz *.definition *.cited *.out *.err *.status */Cargo.lock > SHA256SUMS)
