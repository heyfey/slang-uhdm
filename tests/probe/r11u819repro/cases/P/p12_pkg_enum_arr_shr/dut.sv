package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  localparam int unsigned N = 3;
  typedef e_t [N>>1:0] arr_t;
endpackage
module top (output logic o);
  p::arr_t x;
  assign o = x[0][0];
endmodule
