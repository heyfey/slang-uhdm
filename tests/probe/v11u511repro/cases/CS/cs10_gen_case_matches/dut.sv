module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [7:0] y;
  if (1) begin : g
    always_comb
      case (t) matches
        tagged a .v: y = {4'd0, v};
        tagged b .w: y = w;
      endcase
  end
endmodule
