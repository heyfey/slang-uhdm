package p;
  typedef enum logic [1:0] {A, B, C = 2'd2} e_t;
  localparam int unsigned N = 3;
  typedef e_t [C-1:0] arr_t;
endpackage
module dut; endmodule
