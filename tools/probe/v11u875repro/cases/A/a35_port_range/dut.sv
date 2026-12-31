module top #(parameter [3:0] P = 8)(input [P:0] v, input w, output [3:0] o);
  assign o = v[3:0];
endmodule
