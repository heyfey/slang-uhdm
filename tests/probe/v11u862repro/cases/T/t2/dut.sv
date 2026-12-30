module m(a, q, y);
  input [3:0] a; output [3:0] q; output [3:0] y;
  wire [3:0] a;
  reg [3:0] q = 4'd1;
  wire [3:0] y;
  assign y = a;
endmodule
