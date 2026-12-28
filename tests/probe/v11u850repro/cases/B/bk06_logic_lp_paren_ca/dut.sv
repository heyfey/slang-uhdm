module dut #(parameter int N = 8) (input logic [3:0] a, output logic [7:0] y);
  localparam logic [31:0] W = N + 0;
  assign y = (W)'(a);
endmodule
