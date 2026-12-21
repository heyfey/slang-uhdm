package p;
  typedef enum {
    A0,
    A1,
    A2
  } e_t;
  typedef enum bit [1:0] {
    B0,
    B1
  } b_t;
  class c;
    typedef int unsigned idx_t;
    e_t m;
    b_t n;
    extern function bit is_one();
    extern function bit both(b_t x);
    extern function e_t plain();
    extern function int sum(c::idx_t i, input c::idx_t j);
    extern static function bit st(e_t d);
    extern task tk(output bit r);
    function bit inb();
      return m == A2;
    endfunction
  endclass
  function bit c::is_one();
    return m == A1;
  endfunction
  function bit c::both(b_t x);
    return (m != A0) && (x == B1);
  endfunction
  function e_t c::plain();
    return A2;
  endfunction
  function int c::sum(c::idx_t i, input c::idx_t j);
    return i + j;
  endfunction
  function bit c::st(e_t d);
    begin
      return d inside {A0, A1};
    end
  endfunction
  task c::tk(output bit r);
    r = (m == A1);
  endtask
  function automatic bit pf(e_t d);
    return !(d == A0);
  endfunction
endpackage
package q;
  import p::*;
  class d extends c;
    extern function bit mine();
  endclass
  function bit d::mine();
    return m > A0;
  endfunction
endpackage
package r;
  import q::*;
  int k;
endpackage
interface ifc;
  import p::*;
  c h;
endinterface
module top;
  import r::*;
  p::c o;
  q::d e;
  ifc i0 ();
  bit b;
  initial begin
    o = new;
    e = new;
    b = o.is_one() | o.both(p::B1) | e.mine() | p::pf(p::A1);
    $display(b, k, o.sum(1, 2));
  end
endmodule
