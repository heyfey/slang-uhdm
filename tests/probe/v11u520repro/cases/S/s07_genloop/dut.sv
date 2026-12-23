module m(y);
output [3:0] y;
parameter [3:0] P = 4'b1010;
for (genvar g = 0; g < 4; g++) begin : gl
  assign y[g] = P[g];
end
endmodule
