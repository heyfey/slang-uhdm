typedef struct packed { int a; logic [3:0] b; } ti_t;
module dut (output logic [35:0] o);
  always_comb o = ti_t'{int: 7, default: '0};
endmodule
