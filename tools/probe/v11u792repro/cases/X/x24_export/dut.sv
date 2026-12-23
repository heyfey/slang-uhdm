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
interface bif;
  logic clk;
endinterface
module slave(interface bus);
endmodule
package r;
  import p::*;
  export p::cfg;
endpackage
module top;
  bif BUS();
  slave DUT(.bus(BUS));
  initial begin
    import r::cfg;
    cfg#(int)::set(1);
  end
endmodule
