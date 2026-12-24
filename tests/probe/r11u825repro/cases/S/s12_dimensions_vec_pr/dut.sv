module top (output logic [31:0] o);
  initial o = $dimensions(logic [5:0]);
endmodule
