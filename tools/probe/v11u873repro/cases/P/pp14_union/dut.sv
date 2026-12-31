typedef union packed { logic [3:0] x; logic [3:0] y; } u_t;
module sub(a);
  input u_t [1:0] a;
endmodule
module top;
  u_t [1:0] a;
  sub u(.a(a));
endmodule
