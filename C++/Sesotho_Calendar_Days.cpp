#include <iostream>
using namespace std;

int main() {
    int day;

    cout << "enter a day:" << endl;

    cin >> day;

    if (day == 1) cout << "Mantaha" << endl;
    else if (day == 2) cout << "Labobeli" << endl;
    else if (day == 3) cout << "Laboraro" << endl;
    else if (day == 4) cout << "Labone" << endl;
    else if (day == 5) cout << "Labohlano" << endl;
    else if (day == 6) cout << "Moqebelo" << endl;
    else if (day == 7) cout << "Sontaha" << endl;
    else cout << "Invalid day number" << endl;

    return 0;
}
