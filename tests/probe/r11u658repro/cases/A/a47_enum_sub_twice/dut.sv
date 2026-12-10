package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  localparam int unsigned N = 3;
  typedef e_t [N-1:0] arr_t;
endpackage
module sub(input p::arr_t i, output p::arr_t o); assign o = i; endmodule
module dut(input p::arr_t i, output p::arr_t o1, o2);
  sub u1 (.i(i), .o(o1));
  sub u2 (.i(i), .o(o2));
endmodule
