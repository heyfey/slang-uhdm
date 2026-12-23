package p;
  class node;
    typedef bit map_t [node];
    typedef int cnt_t [string];
    protected map_t m_succ;
    protected cnt_t m_cnt;
    protected node m_next;
    protected node m_list [$];
    protected int m_grid [2][3];
    extern function int walk();
    extern task visit(output int n);
    extern function int deep();
    function int inbody();
      inbody = 0;
      foreach (m_next.m_succ[b]) inbody++;
    endfunction
  endclass
  function int node::walk();
    walk = 0;
    foreach (m_next.m_succ[s]) walk++;
    foreach (m_next.m_cnt[key]) walk += m_next.m_cnt[key];
    foreach (m_succ[own]) walk++;
  endfunction
  task node::visit(output int n);
    n = 0;
    foreach (m_next.m_list[i]) n++;
    foreach (this.m_next.m_succ[t]) n++;
  endtask
  function int node::deep();
    deep = 0;
    foreach (m_next.m_grid[r, c]) deep += m_next.m_grid[r][c];
    foreach (m_next.m_next.m_succ[d]) deep++;
  endfunction
endpackage
module top;
  p::node n;
  int k;
  initial begin
    n = new;
    k = n.walk() + n.deep() + n.inbody();
  end
endmodule
