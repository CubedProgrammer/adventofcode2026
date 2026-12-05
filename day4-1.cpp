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
    int tot = 0;
    for(string barcode : views::istream<string>(cin))
    {
        for(size_t i = 0; i < barcode.size(); ++i)
        {
            if(trySize(barcode, i+1))
            {
                tot += i+1;
                break;
            }
        }
    }
    println("{}", tot);
    return 0;
}
