module c #(parameter int Depth = 8) (
  input  logic [$clog2(Depth):0] a,
  output logic [$clog2(Depth):0] b);
  assign b = a;
endmodule
module dut (input logic [4:0] a, output logic [4:0] b);
  c #(16) u (.a(a), .b(b));
endmodule
