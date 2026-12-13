package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut #(parameter p::arr_t P = '{default: p::B}, parameter p::arr_t Q = '{p::A, p::C, p::A}) (output logic [1:0] y);
  assign y = P[0] ^ Q[1];
endmodule
