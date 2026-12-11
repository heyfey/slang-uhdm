module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef struct packed {logic [1:0] a; logic [1:0] b;} s_t;
  typedef union packed {logic [3:0] r; s_t q;} u_t;
  typedef u_t [1:0] ua_t;
  ua_t s;
endmodule
