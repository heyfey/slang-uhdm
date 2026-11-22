module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [7:0] y; logic c;
  always_comb
    unique case (t) matches
      tagged a .v &&& c: y = {4'd0, v};
      tagged b .w &&& w[0]: y = w;
      default: ;
    endcase
endmodule
