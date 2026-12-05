import std;
using namespace std;
using views::stride;
bool trySize(string_view sv, size_t s)
{
    for(size_t i = 0; i < s; ++i)
    {
        auto chs = to<unordered_set<char>>(stride(sv.substr(i), s));
        chs.erase('?');
        if(chs.size() > 1)
            return false;
    }
    return true;
}
int main(int argl,char**argv)
{
    string combined;
    for(string barcode : views::istream<string>(cin))
        combined += barcode;
    for(size_t i = 0; i < combined.size(); ++i)
    {
        if(trySize(combined, i+1))
        {
            println("{}", i + 1);
            break;
        }
    }
    return 0;
}
