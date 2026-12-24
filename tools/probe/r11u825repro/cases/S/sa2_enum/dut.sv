module top (output logic [31:0] o);
  initial o = $size(enum logic [1:0] {A, B});
endmodule
