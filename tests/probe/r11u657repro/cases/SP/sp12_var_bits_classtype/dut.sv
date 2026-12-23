class C;
  typedef logic [8:0] t;
endclass
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  logic [$bits(C::t)-1:0] v;
  assign v = d_i;
  assign q_o = v;
endmodule
