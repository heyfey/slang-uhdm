interface I;
parameter [3:0] P = 4'b0101;
logic y;
assign y = P[0];
endinterface
module m;
I i();
endmodule
