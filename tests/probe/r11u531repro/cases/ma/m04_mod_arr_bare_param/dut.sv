module child(input logic a, output logic y); assign y = a; endmodule
module dut #(parameter int N = 3) (input logic a, output logic [N-1:0] y);
  child c1[N](.a(a), .y(y));
endmodule
module top (input logic a, output logic [3:0] y);
  dut #(.N(4)) u (.a, .y);
endmodule
