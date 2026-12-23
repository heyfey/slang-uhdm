package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut(input logic [1:0] s, output logic [1:0] y, output logic z);
  localparam p::arr_t P = {p::A, p::B, p::C};
  assign y = P[s];
  assign z = (P[s] == p::B);
endmodule
