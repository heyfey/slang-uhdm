package p;
  class c;
    int v;
    extern function void f();
  endclass
  function void c::f();
    v = 1;
  endfunction
endpackage
package q;
  import p::*;
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
endpackage
interface bif;
  logic clk;
endinterface
module slave(interface bus);
endmodule
module top;
  import p::c;
  bif BUS();
  slave DUT(.bus(BUS));
  initial begin
    import q::cfg;
    cfg#(int)::set(1);
  end
endmodule
