typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub(inout wire s_t p [2]); endmodule
module dut(inout wire s_t a [2]);
  sub u (.p(a));
endmodule
