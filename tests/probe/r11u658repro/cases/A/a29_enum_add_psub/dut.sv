package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  localparam int N = 4-1;
  typedef e_t [N+1:0] arr_t;
endpackage
module dut; endmodule
