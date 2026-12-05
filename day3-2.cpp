import std;
using namespace std;
using ranges::all_of;
using views::cartesian_product;
int main(int argl,char**argv)
{
    auto grid = ranges::to<vector<string>>(views::istream<string>(cin));
    long cnt = 0;
    for(unsigned i = 2; i <= grid.size(); ++i)
    {
        for(auto[y, x]:cartesian_product(views::iota(0zu, grid.size() - i + 1), views::iota(0zu, grid[0].size() - i + 1)))
        {
            size_t w = y + i - 1;
            size_t v = x + i - 1;
            for(unsigned j = 0; j < i - 1; ++j)
                cnt+=ranges::all_of(array{grid[y+j][x],grid[y][v-j],grid[w-j][v],grid[w][x+j]},[](char c){return c=='#';});
        }
    }
    println("{}", cnt);
    return 0;
}
