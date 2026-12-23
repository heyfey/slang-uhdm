package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut (output logic [1:0] y);
  localparam p::arr_t P = '{default: p::B};
  assign y = 2'd0;
endmodule
