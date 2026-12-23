module dut;
  typedef struct packed {logic [3:0] x;} s_t;
  typedef union packed {s_t a; logic [3:0] b;} u_t;
  u_t evt [3];
endmodule
