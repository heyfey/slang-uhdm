module top(output real o);
  typedef union packed { logic [3:0] a; logic [3:0] b; } u_t;
  parameter u_t p = 10/0;
  assign o = p;
endmodule
