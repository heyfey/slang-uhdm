package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut #(parameter p::arr_t P = {2'd1, 2'd0, 2'd2}) (output logic [1:0] y);
  assign y = P[1];
endmodule
