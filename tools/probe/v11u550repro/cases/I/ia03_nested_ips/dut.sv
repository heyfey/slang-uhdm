// v11u550 I/ia03_nested_ips
module dut(input logic clk, input logic [7:0] s, input logic [15:0] wa, input logic d, output logic [7:0] v);
  always_ff @(posedge clk) v[wa[s[0 +: 2] +: 3]] <= d;
endmodule
