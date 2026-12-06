import std;
using namespace std;
using namespace string_view_literals;
using views::cartesian_product, views::enumerate, views::pairwise, views::split;
constexpr array<long, 2>givenVector{-18, 29};
constexpr array<long, 2>givenPos1{47, 30};
array<long, 2>findCoord(mdspan<int, dextents<size_t, 2>>grid, int v)
{
    auto indices = cartesian_product(views::iota(0zu, grid.extent(0)), views::iota(0zu, grid.extent(1)));
    for(auto [i, j] : indices)
    {
        if(grid[i, j] == v)
            return{(long)i, (long)j};
    }
    return{(long)grid.extent(0), (long)grid.extent(1)};
}
int main(int argl,char**argv)
{
    unordered_map<int,vector<int>>graph;
    for(string edges:views::istream<string>(cin))
    {
        auto ind = edges.find('-');
        int v = stoi(edges.substr(0, ind));
        string_view neighbours(edges.data() + ind + 1, edges.size() - ind - 1);
        graph.insert({v, {}});
        for(string s:split(neighbours, ","sv) | views::transform([](const auto&r){return to<string>(r);}))
        {
            int w = stoi(s);
            graph[v].push_back(w);
            graph[w].push_back(v);
        }
    }
    unsigned length(sqrt(graph.size()));
    vector<int>gridBuffer(graph.size());
    mdspan<int, dextents<size_t, 2>>grid(gridBuffer.data(), length, length);
    auto it = ranges::find_if(graph, [](const pair<const int, vector<int>>& p){return p.second.size() == 2;});
    grid[0, 0] = it->first;
    int curr = it->second[0];
    vector<int>nextRow{it->second[1]};
    erase(graph[nextRow[0]], grid[0, 0]);
    erase(graph[curr], grid[0, 0]);
    graph.erase(it);
    while(graph[curr].size() == 2)
    {
        int first = graph[curr][0];
        auto& firstNeighbour = graph[first];
        int nextVertex = firstNeighbour.size() < 4 ? first : graph[curr][1];
        nextRow.push_back(firstNeighbour.size() < 4 ? graph[curr][1] : first);
        graph.erase(curr);
        erase(graph[nextVertex], curr);
        erase(graph[nextRow.back()], curr);
        grid[0, nextRow.size() - 1] = curr;
        curr = nextVertex;
    }
    nextRow.push_back(graph[curr][0]);
    erase(graph[nextRow.back()], curr);
    graph.erase(curr);
    grid[0, nextRow.size() - 1] = curr;
    int r = 1;
    while(graph.size() > length)
    {
        int col = 0;
        for(auto [u, v]:pairwise(nextRow))
        {
            int ind = graph[u][0] == v ? 1 : 0;
            int other = graph[u][ind];
            erase(graph[other], u);
            erase(graph[v], u);
            graph.erase(u);
            grid[r, col] = u;
            u = other;
            ++col;
        }
        int u = nextRow.back();
        nextRow.back() = graph[u][0];
        erase(graph[nextRow.back()], u);
        graph.erase(u);
        grid[r, col] = u;
        ++r;
    }
    for(auto [i, v]:enumerate(nextRow))
        grid[r, i] = v;
    auto pos1 = findCoord(grid, 1);
    auto pos2 = findCoord(grid, 2);
    array<long, 2>vec{pos2[0] - pos1[0], pos2[1] - pos1[1]};
    array<long, 4>mat;
    mat.fill(0);
    if(vec[0] == givenVector[0])
        mat[0] = 1;
    else if(-vec[0] == givenVector[0])
        mat[0] = -1;
    else if(vec[0] == givenVector[1])
        mat[2] = 1;
    else if(-vec[0] == givenVector[1])
        mat[2] = -1;
    if(vec[1] == givenVector[1])
        mat[3] = 1;
    else if(-vec[1] == givenVector[1])
        mat[3] = -1;
    else if(vec[1] == givenVector[0])
        mat[1] = 1;
    else if(-vec[1] == givenVector[0])
        mat[1] = -1;
    auto desired = findCoord(grid, 2026);
    array<long, 2>desiredTransformed{mat[0] * desired[0] + mat[1] * desired[1], mat[2] * desired[0] + mat[3] * desired[1]};
    array<long, 2>pos1Trans{mat[0] * pos1[0] + mat[1] * pos1[1], mat[2] * pos1[0] + mat[3] * pos1[1]};
    desiredTransformed[0] += givenPos1[0] - pos1Trans[0];
    desiredTransformed[1] += givenPos1[1] - pos1Trans[1];
    println("{},{}", desiredTransformed[0], desiredTransformed[1]);
    return 0;
}
