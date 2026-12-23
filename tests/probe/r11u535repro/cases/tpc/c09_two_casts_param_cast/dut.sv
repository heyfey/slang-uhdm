module sub #(parameter int N = 4, parameter type T = logic [N-1:0]) (input logic [31:0] a, output logic [31:0] y);
  localparam int K = 3;
  assign y = {T'(a), N'(a)} + K'(a);
endmodule
module dut(input logic [31:0] a, output logic [31:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
