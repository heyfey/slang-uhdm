package p;
  class phase;
    typedef bit edges_t[phase];
    typedef int list_t[4];
    typedef int q_t[$];
    edges_t m_pred;
    int id;
    extern function void get_pred(ref edges_t out);
    extern function int count();
    extern function int sum_list();
    extern function int sum_q(int n);
  endclass
  function void phase::get_pred(ref edges_t out);
    edges_t pred;
    pred = m_pred;
    foreach (pred[q]) out[q] = 1'b1;
  endfunction
  function int phase::count();
    edges_t pred;
    int n;
    n = 0;
    pred = m_pred;
    foreach (pred[q]) n++;
    return n;
  endfunction
  function int phase::sum_list();
    list_t l;
    int s;
    s = 0;
    foreach (l[i]) l[i] = i;
    foreach (l[i]) s += l[i];
    return s;
  endfunction
  function int phase::sum_q(int n);
    q_t qq;
    int s;
    s = 0;
    for (int i = 0; i < n; i++) qq.push_back(i);
    foreach (qq[i]) s += qq[i];
    return s;
  endfunction
  class hopper;
    extern function int walk(phase ph);
  endclass
  function int hopper::walk(phase ph);
    phase::edges_t edges;
    phase::list_t lst;
    int n;
    n = 0;
    edges = ph.m_pred;
    foreach (edges[e]) n++;
    foreach (lst[i]) n += lst[i];
    return n;
  endfunction
endpackage
module top;
  import p::*;
  phase ph;
  hopper h;
  initial begin
    ph = new;
    h = new;
    $display("%0d %0d %0d %0d", ph.count(), ph.sum_list(), ph.sum_q(3), h.walk(ph));
  end
endmodule
