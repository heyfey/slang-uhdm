module dut;
  typedef enum logic [1:0] {A, B, C} e_t;
  localparam int unsigned N = 3;
  typedef e_t [N-1:0] arr_t;
  arr_t v;
endmodule
