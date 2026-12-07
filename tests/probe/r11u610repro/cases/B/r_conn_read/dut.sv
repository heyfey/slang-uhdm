typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub(input s_t p [2], output s_t q [2]); assign q = p; endmodule
module dut(input s_t a [2], output s_t y [2]);
  sub u (.p(a), .q(y));
endmodule
