module top (output logic [31:0] o);
  typedef logic [5:0] t;
  initial o = $size(t);
endmodule
