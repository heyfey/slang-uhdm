package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:1] arr_t;
endpackage
module top(input logic [1:0] s, output logic [1:0] o);
  localparam p::arr_t V = {p::B, p::C};
  assign o = V[s[0]];
endmodule
