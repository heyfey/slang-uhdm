module m(y);
output y;
parameter [3:0] P = 4'b0100;
if (1) begin : g
  assign y = P[2];
end
endmodule
