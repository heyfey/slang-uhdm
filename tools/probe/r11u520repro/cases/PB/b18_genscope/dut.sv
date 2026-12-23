module m(y);
output y;
parameter [9:1] P = 9'b110;
if (1) begin : g
  assign y = P[2];
end
endmodule
