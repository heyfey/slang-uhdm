package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  typedef e_t [2:0] darr_t;
  localparam int K = 1;
endpackage
module dut #(parameter p::arr_t P = '{p::C, p::C, p::C}) (output logic [1:0] y);
  assign y = P[0];
endmodule
