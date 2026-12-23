package p;
  class C;
    typedef logic [7:0] t;
  endclass
endpackage
module dut (input logic [7:0] d_i, output logic [7:0] q_o);
  logic [$bits(p::C::t)-1:0] v;
  assign v = d_i;
  assign q_o = v;
endmodule
