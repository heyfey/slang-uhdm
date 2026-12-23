module child(input logic a, output logic y); assign y = a; endmodule
module dut #(parameter int N = 4, parameter int M = 2) (input logic a, output logic [1:0] y);
  child c1[N-M](.a(a), .y(y));
endmodule
