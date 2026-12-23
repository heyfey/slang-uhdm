module dut #(parameter int D = 8) (input logic [0:3] a, output logic [0:3] b);
  logic [0:$clog2(D)] w;
  assign w = a;
  assign b = w;
endmodule
