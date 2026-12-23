package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  localparam int unsigned N = 3;
  typedef e_t [N-2'b01:0] arr_t;
endpackage
module dut; endmodule
