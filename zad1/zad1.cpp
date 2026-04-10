#include <iostream>
#include <string>
using namespace std;

string compressString(const string& s);

int main() {
    string s;
    cout << "Введите строку: ";
    cin >> s;
    cout << compressString(s) << endl;
    return 0;
}

string compressString(const string& s) {
    string result;
    int count = 1;
    for (size_t i = 1; i <= s.size(); i++) {
        if (i < s.size() && s[i] == s[i - 1]) {
            count++;
        } else {
            result += s[i - 1];
            result += to_string(count);
            count = 1;
        }
    }
    return result.size() < s.size() ? result : s;
}

// ? - тогда : иначе - тернарная операция 