typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub(output s_t p [2]); assign p[0] = '0; assign p[1] = '1; endmodule
module dut(output s_t a [2]);
  sub u (.p(a));
endmodule
