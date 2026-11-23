interface I;
parameter [3:0] P = 4'b0110;
logic [1:0] y;
assign y[0] = P[1] ^ P[2];
endinterface
module m;
I i();
endmodule
