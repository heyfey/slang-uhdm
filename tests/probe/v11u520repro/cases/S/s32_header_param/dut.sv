module m #(parameter [3:0] P = 4'b0110) (output y);
assign y = P[2];
endmodule
