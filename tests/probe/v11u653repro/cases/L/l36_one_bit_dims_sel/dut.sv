module top(output logic [1:0] o);
  enum logic {L0 = 1'b0, L1 = 1'b1} [1:0] ov;
  assign ov[0] = L1;
  assign ov[1] = L0;
  assign o = ov;
endmodule
