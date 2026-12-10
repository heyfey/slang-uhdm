package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  localparam int unsigned N = 3;
  typedef e_t [N-1:0] arr_t;
endpackage
module dut import p::*; (input arr_t i, output arr_t o); assign o = i; endmodule
