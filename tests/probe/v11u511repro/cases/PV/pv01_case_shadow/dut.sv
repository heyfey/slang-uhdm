module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [7:0] y; logic [3:0] v;
  always_comb
    case (t) matches
      tagged a .v: y = {4'd0, v};
      default: y = {4'd0, v};
    endcase
endmodule
