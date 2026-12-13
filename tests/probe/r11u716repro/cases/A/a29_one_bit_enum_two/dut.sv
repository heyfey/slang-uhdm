package p;
  typedef enum logic {X, Y} b_t;
  typedef b_t [0:0] one_t;
  typedef b_t [0:1] two_t;
endpackage
module dut #(parameter p::two_t P = '{default: p::Y}) (output logic y);
  assign y = 1'b0;
endmodule
