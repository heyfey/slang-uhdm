module inner #(parameter W = 1) (output [W-1:0] o, input [W-1:0] i);
  assign o = i;
endmodule
module top;
  logic [1:0] a, b, c, y, z, w;
  inner #(.W(2)) u_a (.o(y), .i(a)), u_b (.o(z), .i(b)), u_c (.o(w), .i(c));
endmodule
