module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  logic [3:0] y;
  task automatic tk(u t);
    if (t matches tagged b .w &&& w > 8'd5) y = w[3:0];
  endtask
  u x;
  initial tk(x);
endmodule
