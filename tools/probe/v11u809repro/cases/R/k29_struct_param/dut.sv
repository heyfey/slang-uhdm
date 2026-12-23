module leaf #(parameter W = 4) (input [W-1:0] i, output [W-1:0] o);
  assign o = i;
endmodule
module mid #(parameter P = 2) (input [7:0] e, input b, input p, output [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  localparam s_t SP = 4'd3;
  leaf #(.W(4)) u(e[SP:0] | 4'd0, o);
endmodule
module top(input [7:0] e, input b, input p, output [3:0] o);
  mid #(.P(3)) m(e, b, p, o);
endmodule
