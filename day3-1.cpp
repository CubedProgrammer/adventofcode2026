import std;
using namespace std;
using views::slide;
int main(int argl,char**argv)
{
    auto grid = ranges::to<vector<string>>(views::istream<string>(cin));
    long cnt = 0;
    for(unsigned i = 2; i <= grid.size(); ++i)
    {
        for(auto m: slide(grid, i))
            for(auto [u, v]:views::zip(slide(m.front(), i), slide(m.back(), i)))
                cnt += u.front() == '#' && u.front() == v.front() && v.front() == u.back() && u.back() == v.back();
    }
    println("{}", cnt);
    return 0;
}
