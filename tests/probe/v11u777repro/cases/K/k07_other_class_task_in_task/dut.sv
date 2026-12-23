package up;
  class oth;
    task t(int x);
    endtask
  endclass
  class ph;
    typedef bit edges_t[ph];
    typedef bit iset_t[int];
    protected edges_t m_succ;
    extern task tw(int fi);
    extern function int walk(ph from, int fi);
  endclass
  function int ph::walk(ph from, int fi);
    edges_t visited;
    iset_t iv;
    int n = 0;
    n++;
    return n;
  endfunction
  task ph::tw(int fi);
    oth o2;
    o2.t(fi);
  endtask
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::ph o;
  initial begin
    o = new;
    $display(o.walk(o, 1), ap::k);
  end
endmodule
