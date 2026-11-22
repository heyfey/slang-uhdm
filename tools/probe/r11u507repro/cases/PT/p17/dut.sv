package p;
  parameter int a = 128;
  parameter int b = ((a == 1) || (a == 0)) ? 1 : $clog2(a);
  typedef struct packed { logic [b-1:0] f; } s_t;
endpackage
module top; endmodule
