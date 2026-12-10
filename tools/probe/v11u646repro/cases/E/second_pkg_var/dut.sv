package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
package q;
  p::arr_t v;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
