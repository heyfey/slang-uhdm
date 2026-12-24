module top (output logic [31:0] o);
  initial o = $size(logic [5:0][1:0]);
endmodule
