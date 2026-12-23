package pk;
parameter [3:0] P = 4'b0101;
endpackage
module m(y);
output y;
assign y = pk::P[2];
endmodule
