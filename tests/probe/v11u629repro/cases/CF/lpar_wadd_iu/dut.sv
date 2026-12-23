module top;
  localparam int unsigned P = 200;
  localparam int unsigned Q = 3;
  localparam int W = 8;
  logic [16-1:0] o;
  assign o = W'(P) + W'(5);
endmodule
