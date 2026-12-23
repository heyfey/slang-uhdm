package p;
  typedef logic [1:0] e_t; localparam e_t A = 2'd0, B = 2'd1, C = 2'd2;
  typedef e_t [0:2] arr_t;
endpackage
module dut #(parameter p::arr_t P = '{default: p::B}) (output logic [1:0] y);
  assign y = 2'd0;
endmodule
