package q;
  localparam int unsigned N = 3;
endpackage
package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [q::N-1:0] arr_t;
endpackage
module dut; endmodule
