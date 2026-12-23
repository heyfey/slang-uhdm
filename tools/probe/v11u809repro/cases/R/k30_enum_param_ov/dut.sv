typedef enum {E0, E1, E2, E3} en_t;
module leaf #(parameter W = 4) (input [W-1:0] i, output [W-1:0] o);
  assign o = i;
endmodule
module mid #(parameter en_t EV = E1) (input [7:0] e, input b, input p, output [3:0] o);
  leaf #(.W(4)) u(e[EV:0] | 4'd0, o);
endmodule
module top(input [7:0] e, input b, input p, output [3:0] o);
  mid #(.EV(E3)) m(e, b, p, o);
endmodule
