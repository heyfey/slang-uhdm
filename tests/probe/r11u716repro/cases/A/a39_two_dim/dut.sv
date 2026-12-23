package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:1][0:2] arr2_t;
endpackage
module dut #(parameter p::arr2_t P = '{default: p::B}) (output logic [1:0] y);
  assign y = 2'd0;
endmodule
