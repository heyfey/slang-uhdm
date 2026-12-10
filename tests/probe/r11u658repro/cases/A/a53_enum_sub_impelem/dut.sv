package q;
  typedef enum logic [1:0] {A, B, C} e_t;
endpackage
package p;
  import q::*;
  localparam int unsigned N = 3;
  typedef e_t [N-1:0] arr_t;
endpackage
module dut; endmodule
