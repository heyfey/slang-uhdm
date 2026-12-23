module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [7:0] y;
  always_comb
    casex (t) matches
      tagged a .v: y = {4'd0, v};
      default: y = 8'hee;
      tagged b .w: y = w;
    endcase
endmodule
