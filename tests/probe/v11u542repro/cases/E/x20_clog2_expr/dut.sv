module dut #(parameter int D = 8) (input logic [4:0] a, output logic [4:0] b);
  logic [$clog2(D*2):0] w;
  assign w = a;
  assign b = w;
endmodule
