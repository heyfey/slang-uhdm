module dut #(parameter int P = 7) (input logic [3:0] a, output logic [3:0] b);
  logic [$countones(P):0] w;
  assign w = a;
  assign b = w;
endmodule
