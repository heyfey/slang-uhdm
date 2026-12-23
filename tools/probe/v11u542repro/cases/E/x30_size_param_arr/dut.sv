module dut #(parameter int A [3] = '{1,2,3}) (input logic [3:0] a, output logic [3:0] b);
  logic [$size(A):0] w;
  assign w = a;
  assign b = w;
endmodule
