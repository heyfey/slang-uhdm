typedef int i_t;
typedef struct packed { i_t a; logic [3:0] b; } ti_t;
module dut (output ti_t o);
  always_comb o = ti_t'{int: 7, default: '0};
endmodule
