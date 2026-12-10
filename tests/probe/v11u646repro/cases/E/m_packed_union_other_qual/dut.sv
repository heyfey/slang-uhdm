package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
package q;
  typedef union packed { p::arr_t m; logic [5:0] n; } u_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
