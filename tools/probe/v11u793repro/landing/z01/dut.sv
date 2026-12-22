module sub #(parameter Q = 3'bz1x) (output [5:0] a, output [2:0] b, output [1:0] c);
  assign a = Q;
  assign b = Q;
  assign c = Q;
endmodule
module top(output [7:0] o0, output [15:0] o1, output [7:0] o2, output [7:0] o3,
           output [5:0] a0, output [2:0] b0, output [1:0] c0,
           output [5:0] a1, output [2:0] b1, output [1:0] c1);
  parameter P = 4'b1x0x;
  localparam L = 4'bzz01;
  parameter [5:0] T = 6'b0x1z01;
  parameter K = 4'b1001;
  wire [7:0] w;
  assign o0 = P;
  assign o1 = P;
  assign o2 = L;
  assign o3 = T;
  assign w = K;
  sub u0(.a(a0), .b(b0), .c(c0));
  sub #(.Q(5'b1x1z0)) u1(.a(a1), .b(b1), .c(c1));
endmodule
