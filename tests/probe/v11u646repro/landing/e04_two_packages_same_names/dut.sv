package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
package q;
  typedef enum logic [2:0] {D, E, F} e_t;
  typedef e_t [0:1] arr_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
