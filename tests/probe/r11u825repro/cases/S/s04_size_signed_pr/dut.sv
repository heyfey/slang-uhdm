module top (output logic [31:0] o);
  initial o = $size(logic signed [5:0]);
endmodule
