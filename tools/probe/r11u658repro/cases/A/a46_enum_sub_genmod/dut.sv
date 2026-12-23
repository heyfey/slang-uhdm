package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  localparam int unsigned N = 3;
  typedef e_t [N-1:0] arr_t;
endpackage
module sub(input p::arr_t i, output p::arr_t o); assign o = i; endmodule
module dut(input p::arr_t i, output p::arr_t o [3]);
  for (genvar g = 0; g < 3; g++) begin : gf
    sub u (.i(i), .o(o[g]));
  end
endmodule
