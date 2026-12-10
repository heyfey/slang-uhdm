package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  typedef struct packed { arr_t m; } s_t;
  typedef s_t [1:0] sarr_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
