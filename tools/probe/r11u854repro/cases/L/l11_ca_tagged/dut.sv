module top(output logic z);
  typedef union tagged { void n; int v; } u_t;
  u_t x;
  assign z = x matches tagged v .w ? 0 : 1;
endmodule
