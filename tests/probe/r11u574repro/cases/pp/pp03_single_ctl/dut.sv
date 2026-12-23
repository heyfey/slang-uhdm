`define ICG my_gate
module `ICG (output logic q);
  assign q = 1'b0;
endmodule
module dut(output logic q);
  my_gate u (.q(q));
endmodule
