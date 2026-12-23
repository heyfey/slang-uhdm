module m(output logic y);
parameter logic [3:0] P = 4'b0110;
assign y = P[2];
endmodule
