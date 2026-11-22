module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  logic [7:0] y;
  task automatic tk(u t);
    case (t) matches
      tagged a .v &&& (v != 0): y = {4'd0, v};
      default: y = 8'd0;
    endcase
  endtask
  u x;
  initial tk(x);
endmodule
