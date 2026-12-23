module sub(input logic [3:0] a);
  logic [3:0] r;
  assign r = a;
endmodule
module dut #(parameter int N = 2, parameter int K = 1) (input logic [3:0] x, output logic [3:0] y);
  sub u[1:0](.a(x));
  assign y = ~u[N-1].r;
endmodule
