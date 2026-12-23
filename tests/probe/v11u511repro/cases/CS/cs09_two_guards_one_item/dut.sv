module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [7:0] y; logic c, d;
  always_comb
    case (t) matches
      tagged a .v &&& (c && d): y = {4'd0, v};
      default: y = 8'd0;
    endcase
endmodule
