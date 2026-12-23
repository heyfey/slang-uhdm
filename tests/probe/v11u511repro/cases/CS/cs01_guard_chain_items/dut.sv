module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; void n; } u;
  u t; logic [7:0] y; logic c;
  always_comb
    case (t) matches
      tagged a .v &&& c: y = {4'd0, v};
      tagged a .v: y = 8'd1;
      tagged b 8'd0: y = 8'd2;
      tagged b .*: y = 8'd3;
      tagged n: y = 8'd4;
    endcase
endmodule
