module child(input logic a, output logic y); assign y = a; endmodule
module dut #(parameter int N = 2) (input logic a, output logic [2*N-1:0] y);
  child c1[2*N](.a(a), .y(y));
endmodule
module top (input logic a, output logic [5:0] y1, output logic [3:0] y2);
  dut #(.N(3)) u1 (.a, .y(y1));
  dut u2 (.a, .y(y2));
endmodule
