module dut #(parameter logic [7:2] P = 0) (input logic [7:0] a, output logic [7:0] b);
  logic [$high(P):0] w;
  assign w = a;
  assign b = w;
endmodule
