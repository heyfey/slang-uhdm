package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
import p::*;
module dut #(parameter arr_t P = '{default: B}) (output logic [1:0] y);
  assign y = 2'd0;
endmodule
