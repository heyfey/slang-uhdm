module dut #(parameter int D = 8, parameter logic [2:0] P = 0) (input logic [15:0] a, output logic [15:0] b);
  logic [$clog2(D):0][$bits(P):0] w;
  assign w = a;
  assign b = w;
endmodule
