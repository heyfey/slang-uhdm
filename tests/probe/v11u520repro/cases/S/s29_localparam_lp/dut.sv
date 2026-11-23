module m(y);
output y;
localparam logic [7:0] P = 8'h80;
assign y = P[7];
endmodule
