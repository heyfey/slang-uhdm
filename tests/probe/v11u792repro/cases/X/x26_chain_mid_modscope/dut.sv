package p;
  class c;
    int v;
    extern function void f();
  endclass
  function void c::f();
    v = 1;
  endfunction
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
endpackage
package q;
  import p::*;
  class d;
    int u;
    extern function void h();
  endclass
  function void d::h();
    u = 1;
  endfunction
  class qcfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
endpackage
interface bif;
  logic clk;
endinterface
module slave(interface bus);
endmodule
package r;
  import q::*;
  class rc;
    int w;
  endclass
endpackage
module top;
  import q::*;
  bif BUS();
  slave DUT(.bus(BUS));
  initial begin
    import r::rc;
    rc o;
    o = new;
  end
endmodule
