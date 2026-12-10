module top(output logic [7:0] o);
  enum logic [1:0] {M0, M1} [1:0] va, vb;
  assign va = '0;
  assign vb = '1;
  assign o = {va, vb};
endmodule
