import std;
using namespace std;
using ranges::fold_left;
string press(string s, const string& button)
{
    if(button == "bksp")
    {
        if(s.size() == 1)
            s[0] = '0';
        else
            s.pop_back();
    }
    else if(button == "oct")
        s = format("{:o}", stol(s));
    else if(button.size() == 4)
    {
        ranges::replace(s, button.front(), button.back());
        if(button.back() == '0')
        {
            size_t ind = 0;
            for(; ind < s.size() - 1; ++ind)
            {
                if(s[ind] != '0')
                    break;
            }
            s.erase(0, ind);
        }
    }
    else if(button[0] == '*')
        s = format("{}", stol(s) * (button[1] - '0'));
    else if(button[0] == '/')
        s = format("{}", stol(s) / (button[1] - '0'));
    else if(s == "0")
        s[0] = button[0];
    else
        s.push_back(button[0]);
    return s;
}
void search(unordered_set<long>& numbers, const string&current, const vector<string>& buttons, unsigned depth)
{
    if(!numbers.insert(stol(current)).second)
        return;
    if(depth == 0)
        return;
    for(const string& butt : buttons)
    {
        string next = press(current, butt);
        if(stoi(next) < 10000)
            search(numbers, next, buttons, depth - 1);
    }
}
int main(int argl,char**argv)
{
    auto buttons = to<vector<string>>(views::istream<string>(cin));
    unordered_set<long>numbers;
    for(string& butt : buttons)
    {
        butt.erase(prev(butt.end()));
        butt.erase(butt.begin());
    }
    search(numbers, "0", buttons, 99999);
    println("{}", fold_left(numbers, 0, plus<long>()));
    return 0;
}
