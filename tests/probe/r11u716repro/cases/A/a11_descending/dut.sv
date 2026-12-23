package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  typedef e_t [2:0] darr_t;
endpackage
module dut #(parameter p::darr_t P = '{default: p::A, 2: p::B}) (output logic [1:0] y);
  assign y = 2'd0;
endmodule
