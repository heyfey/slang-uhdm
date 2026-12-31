module top #(parameter [3:0] P = 8) (input [10:0] v, output o);
  assign o = v[P];
endmodule
