package p;
  class ph;
    typedef bit edges_t [ph];
    protected edges_t m_succ;
    protected ph m_end;
    extern function void preds(ref edges_t out);
    extern function int add();
  endclass
  function void ph::preds(ref edges_t out);
    edges_t all;
    bit tab [int];
    foreach (m_end.m_succ[succ]) all[succ] = 1;
    foreach (all[succ]) out[succ] = 1;
    foreach (tab[succ]) tab[succ] = 0;
  endfunction
  function int ph::add();
    int q [$];
    edges_t mine;
    add = 0;
    foreach (q[succ]) add += q[succ];
    foreach (m_end.m_succ[succ]) add++;
    foreach (mine[succ]) add++;
  endfunction
endpackage
module top;
  p::ph h;
  int k;
  initial begin
    h = new;
    k = h.add();
  end
endmodule
