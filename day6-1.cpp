import std;
using namespace std;
using namespace string_view_literals;
using views::split;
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
    while(graph.size() > 9)
    {
        unordered_set<int>outer;
        for(auto& [v, n]:graph)
        {
            if(n.size() < 4)
            {
                outer.insert(v);
                n.clear();
            }
        }
        for(auto& [v, n]:graph)
            erase_if(n, [&outer](int x){return outer.contains(x);});
        erase_if(graph, [](const pair<const int, vector<int>>& p){return p.second.size() == 0;});
    }
    auto it = ranges::find_if(graph, [](const pair<const int, vector<int>>& p){return p.second.size() == 4;});
    println("{}", it->first);
    return 0;
}
