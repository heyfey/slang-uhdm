module dut #(parameter int D = 8) (input logic [3:0] a, output logic [3:0] b);
  wire [$clog2(D):0] w = a;
  assign b = w;
endmodule
