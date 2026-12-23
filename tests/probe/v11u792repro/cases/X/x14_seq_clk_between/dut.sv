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
  logic clk;
  bif BUS();
  slave DUT(.bus(BUS));
  sequence s1;
    @(posedge clk) 1;
  endsequence
  clocking cb @(posedge clk);
  endclocking
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
  sub u1(.a(n1), .b(m1));
endmodule
