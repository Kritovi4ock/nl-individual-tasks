function compare_labels(a, b)
    same = 0
    common = 0
    for (x, y) in zip(a, b)
        if x != '?' && y != '?'
            common += 1
            same += (x == y)
        end
    end
    return same, common
end

function main()
    n = parse(Int, readline())
    rows = [strip(readline()) for _ in 1:n]
    n >= 2 || error("Нужно хотя бы две строки")
    all(r -> length(r) == length(rows[1]), rows) || error("Разная длина")
    pairs = [(i, j) for i in 1:n for j in i+1:n]
    results = Vector{Tuple{Int,Int}}(undef, length(pairs))
    Threads.@threads for k in eachindex(pairs)
        i, j = pairs[k]
        results[k] = compare_labels(rows[i], rows[j])
    end
    for (k, (i, j)) in enumerate(pairs)
        same, common = results[k]
        println("$i-$j: $same из $common")
    end
end

main()
