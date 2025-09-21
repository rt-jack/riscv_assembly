#include <iostream>
using namespace std;

int main() {

    int litres;

    cout << "litres: "<< endl;

    cin >> litres;

    int containers = litres / 20;
    int remainder = litres % 20;

    cout << "20L containers: " << containers << endl;
    cout << "Remaining litres: " << remainder << endl;

    return 0;
}
