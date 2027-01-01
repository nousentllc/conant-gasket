def pull(D, j, a, e):
    b = 1 << (D - 1)
    h, x = divmod(a, b)
    x *= 2
    if not h or e:
        yield ((j + 1) % D, x)
    if j == 0:
        if not h or not e:
            yield (0, x + 1)
        if not h and e:
            yield (0, x)


def seen(D):
    S = {(0, 0)}
    q = [(0, 0)]
    for j, a in q:
        for e in [0, 1]:
            for p in pull(D, j, a, e):
                if p not in S:
                    S.add(p)
                    q.append(p)
    return sorted(S)


if __name__ == "__main__":
    for D in range(2, 9):
        S = seen(D)
        print(D, len(S), [sum(i == j for i, a in S) for j in range(D)])


def emit(D):
    S = seen(D)
    B = {p: i for i, p in enumerate(S)}
    print(D, len(S))
    for j, a in S:
        print(
            int(a == 0),
            *(
                str(len(v)) + " " + " ".join(map(str, v))
                for v in [[B[p] for p in pull(D, j, a, e)] for e in [0, 1]]
            ),
        )
