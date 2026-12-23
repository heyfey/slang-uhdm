module top(output logic [7:0] o);
  enum logic [1:0] {OM0, OM1} [2*2-1:0] ov;
  assign ov = '0;
  assign o = ov;
endmodule
