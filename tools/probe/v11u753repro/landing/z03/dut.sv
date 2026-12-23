package p;
  class node;
    int id;
  endclass
  class graph;
    typedef bit edges_t[node];
    typedef node list_t[$];
    typedef int cnt_t[string];
    protected edges_t m_succ;
    protected list_t  m_all;
    cnt_t m_cnt;
    extern function void collect(ref edges_t found, input node from);
    extern function void add(node n, list_t more);
    extern task run(output cnt_t c);
    function int count(edges_t e);
      int k;
      k = 0;
      foreach (e[n]) k++;
      return k;
    endfunction
    extern function int total();
  endclass
  function void graph::collect(ref edges_t found, input node from);
    foreach (m_succ[s]) begin
      found[s] = 1;
    end
  endfunction
  function void graph::add(node n, list_t more);
    m_all.push_back(n);
    foreach (more[i]) m_all.push_back(more[i]);
    m_succ[n] = 1;
  endfunction
  task graph::run(output cnt_t c);
    foreach (m_cnt[k]) c[k] = m_cnt[k];
  endtask
  function int graph::total();
    edges_t seen;
    int t;
    t = 0;
    foreach (m_succ[s]) seen[s] = 1;
    foreach (seen[s]) t++;
    return t;
  endfunction
endpackage
module top;
  import p::*;
  graph g;
  initial begin
    g = new;
  end
endmodule
