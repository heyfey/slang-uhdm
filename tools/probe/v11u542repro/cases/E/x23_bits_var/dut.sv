module dut (input logic [5:0] a, output logic [6:0] b);
  logic [$bits(a):0] w;
  assign w = {1'b0, a};
  assign b = w;
endmodule
