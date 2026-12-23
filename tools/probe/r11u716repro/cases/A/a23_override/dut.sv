package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  typedef e_t [2:0] darr_t;
  localparam int K = 1;
endpackage
module sub #(parameter p::arr_t P = '{default: p::B}) (output logic [1:0] y);
  assign y = P[1];
endmodule
module dut (output logic [1:0] y1);
  sub #(.P('{p::C, p::A, p::B})) u1 (.y(y1));
endmodule
