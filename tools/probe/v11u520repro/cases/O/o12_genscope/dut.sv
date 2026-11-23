module m(y);
output [1:0] y;
parameter [3:0] P = 4'b0110;
if (1) begin : g
  assign y[0] = P[1] ^ P[2];
end
endmodule
