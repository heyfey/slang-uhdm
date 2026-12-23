module top;
  typedef union tagged packed { logic [3:0] p; logic [3:0] q; } in_t;
  typedef union tagged packed { in_t a; logic [4:0] b; } u;
  u x; logic [3:0] d;
  initial x = tagged a (tagged q d);
endmodule
