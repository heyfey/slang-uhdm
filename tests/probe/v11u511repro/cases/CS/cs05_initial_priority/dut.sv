module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [7:0] y;
  initial
    priority case (t) matches
      tagged a .v: begin y = {4'd0, v}; y = y + 1; end
      tagged b .w: y = w;
    endcase
endmodule
