module top (output [63:0] o, output [15:0] p, output [23:0] q);
  parameter [63:0] A = "hello";
  parameter signed B = "ab";
  parameter C = "xyz";
  parameter unsigned [15:0] D = "cd";
  assign o = A;
  assign p = D;
  assign q = C;
endmodule
