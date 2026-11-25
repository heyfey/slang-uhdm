module dut #(parameter int D = 64, parameter int E = 4) (input logic [4:0] a, output logic [4:0] b);
  logic [$clog2(D):$clog2(E)] w;
  assign w = a;
  assign b = w;
endmodule
