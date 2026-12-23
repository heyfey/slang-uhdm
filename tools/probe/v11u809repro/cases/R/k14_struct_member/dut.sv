module leaf #(parameter W = 4) (input [W-1:0] i, output [W-1:0] o);
  assign o = i;
endmodule
module mid #(parameter P = 2) (input [7:0] e, input b, input p, output [3:0] o);
  typedef struct packed { logic [7:0] f; } s_t;
  s_t s;
  assign s.f = e;
  leaf #(.W(4)) u(s.f[P:0] | 4'd0, o);
endmodule
module top(input [7:0] e, input b, input p, output [3:0] o);
  mid #(.P(3)) m(e, b, p, o);
endmodule
