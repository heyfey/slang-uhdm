// v11u550 I/ia10_ternary_idx
module dut(input logic clk, input logic en, input logic [7:0] s, output logic [3:0] v);
  always_ff @(posedge clk) v[en ? s[0 +: 2] : s[2 +: 2]] <= 1'b1;
endmodule
