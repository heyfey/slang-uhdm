package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  typedef union packed { arr_t m; logic [5:0] n; } s_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
