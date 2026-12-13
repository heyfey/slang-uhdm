package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  typedef e_t [2:0] darr_t;
endpackage
module dut (output logic [1:0] y);
  localparam p::arr_t P = '{p::C, p::A, p::B};
  assign y = P[0];
endmodule
