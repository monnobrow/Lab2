def compress_string(s: str) -> str: ### обьевление фции с последующим возвращением строки
    if not s:
        return s
    resultat = []
    count = 1
    for i in range(1, len(s)):
        if s[i] == s[i - 1]:
            count += 1
        else:
            resultat.append(s[i - 1])
            resultat.append(str(count))
            count = 1
    resultat.append(s[-1])
    resultat.append(str(count))
    result = ''.join(resultat) ### склейка списка в строку
    if len(result) >= len(s):
        return s

    return result


def main():
    s = input("Введите строку: ")
    result = compress_string(s)
    print("Результат:", result)


if __name__ == "__main__":
    main()