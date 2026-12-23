module top;
  typedef union tagged packed { logic [3:0] p; logic [3:0] q; } in_t;
  typedef union tagged packed { in_t a; logic [3:0] b; } u;
  u t; logic [3:0] y;
  always_comb
    case (t) matches
      tagged a tagged p .v: y = v;
      tagged a tagged q .*: y = 4'd1;
      default: y = 4'd0;
    endcase
endmodule
