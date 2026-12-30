module m(a, q, y);
  input wire [3:0] a; output reg [3:0] q = 4'd1; output wire [3:0] y;
  assign y = a;
endmodule
