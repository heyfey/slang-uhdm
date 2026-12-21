package up;
  class ph;
    typedef bit edges_t[ph];
    typedef int list_t[$];
    typedef byte fix_t[4];
    typedef int unsigned cnt_t;
    extern function int g();
    extern task t(int n);
    function int inb();
      list_t here;
      here[0] = 1;
      return here[0];
    endfunction
  endclass
  class hop;
    extern function int g(ph::list_t formal);
  endclass
  function int ph::g();
    edges_t pr;
    list_t lq;
    cnt_t c;
    pr[this] = 1;
    lq[0] = 2;
    c = 3;
    return pr.num() + lq[0] + c;
  endfunction
  task ph::t(int n);
    begin
      fix_t f;
      ph::list_t scoped_own;
      f[0] = 8'(n);
      scoped_own[0] = n;
    end
  endtask
  function int hop::g(ph::list_t formal);
    ph::edges_t e;
    ph::fix_t x;
    ph::cnt_t y;
    x[1] = 1;
    y = 2;
    return e.num() + formal[0] + y;
  endfunction
endpackage
package ap;
  import up::*;
  class sub extends ph;
  endclass
endpackage
module top;
  up::ph o;
  up::hop h;
  ap::sub s;
  int q[$];
  initial begin
    o = new;
    h = new;
    s = new;
    o.t(1);
    $display(o.g(), h.g(q), s.inb());
  end
endmodule
