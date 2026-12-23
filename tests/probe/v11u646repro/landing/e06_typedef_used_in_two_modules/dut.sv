package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module child(input logic [5:0] i, output logic [5:0] o);
  p::arr_t v;
  assign v = i;
  assign o = v;
endmodule
module dut(input logic [5:0] x, output logic [5:0] y);
  p::arr_t w;
  assign w = x;
  child c0 (.i(w), .o(y));
endmodule
