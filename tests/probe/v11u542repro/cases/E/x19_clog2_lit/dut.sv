module dut (input logic [4:0] a, output logic [4:0] b);
  logic [$clog2(16):0] w;
  assign w = a;
  assign b = w;
endmodule
