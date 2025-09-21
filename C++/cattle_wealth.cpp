#include <iostream>
using namespace std;

int main() {

    int cattle;

    cout << "cattle: "<< endl;

    cin >> cattle;

    cout << "Owner has " << cattle << " cattle: ";

    if (cattle < 8) {
        cout << "Not enough for bohali" << endl;
    }
    else if (cattle < 20) {
        cout << "Small herd" << endl;
    }
    else {
        cout << "Wealthy cattle owner" << endl;
    }

    return 0;
}
