module top(output logic [31:0] o);
  enum int {I0 = 'h3c, I1} iv;
  assign iv = I1;
  assign o = iv;
endmodule
