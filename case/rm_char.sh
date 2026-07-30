for f in /scratch/kqa5se/case/Case_*/Ca*.jou; do
    tr -d '\r' < "$f" > "${f}.tmp" && mv "${f}.tmp" "$f"
    echo "Cleaned $f"
done

