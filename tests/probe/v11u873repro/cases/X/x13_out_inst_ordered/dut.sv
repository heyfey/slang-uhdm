module m (output .p(r[3:0]), input .q(w[1:0]));
logic [7:0] r;
wire [7:0] w;
endmodule
module top;
  wire [3:0] x;
  logic [1:0] y;
  m u (x, y);
endmodule
