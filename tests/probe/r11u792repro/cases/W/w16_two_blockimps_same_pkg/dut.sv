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
module top;
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
  bif BUS();
  slave DUT(.bus(BUS));
  initial begin
    import p::cfg;
    cfg#(int)::set(2);
  end
endmodule
