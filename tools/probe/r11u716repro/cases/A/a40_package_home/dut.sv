package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
package q;
  localparam p::arr_t QP = '{default: p::B};
endpackage
module dut (output logic [1:0] y);
  assign y = q::QP[1];
endmodule
