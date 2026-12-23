module dut #(parameter logic [6:0] P = 0) (input logic [6:0] a, output logic [6:0] b);
  logic [$left(P):0] w;
  assign w = a;
  assign b = w;
endmodule
