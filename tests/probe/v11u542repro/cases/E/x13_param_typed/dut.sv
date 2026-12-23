module dut #(parameter int D = 8, parameter logic [$clog2(D):0] Q = 1) (input logic [3:0] a, output logic [3:0] b);
  assign b = a + Q;
endmodule
