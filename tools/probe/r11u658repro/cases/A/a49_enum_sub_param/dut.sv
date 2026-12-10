package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  localparam int unsigned N = 3;
  typedef e_t [N-1:0] arr_t;
endpackage
module dut #(parameter p::arr_t P = '0) (output logic [5:0] o); assign o = P; endmodule
