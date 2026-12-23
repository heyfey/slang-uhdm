class C #(parameter int W = 8);
  typedef logic [W-1:0] t;
endclass
module dut (input logic [7:0] d_i, output logic [7:0] q_o);
  logic [$bits(C#(8)::t)-1:0] v;
  assign v = d_i;
  assign q_o = v;
endmodule
