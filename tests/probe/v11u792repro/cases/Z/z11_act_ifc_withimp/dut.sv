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
module sub(input a, output b);
endmodule
module top;
  import p::*;
  sub u(.a(1'b0), .b(y));
  bif BUS();
  slave DUT(.bus(BUS));
  initial cfg#(int)::set(1);
endmodule
