module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef T [1:0] t2_t;
  typedef struct packed { t2_t m; } st_t;
  st_t s;
endmodule
