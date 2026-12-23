package p;
  typedef logic [1:0] e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut #(parameter p::arr_t P = '{default: 2'd1}) (output logic [1:0] y);
  assign y = 2'd0;
endmodule
