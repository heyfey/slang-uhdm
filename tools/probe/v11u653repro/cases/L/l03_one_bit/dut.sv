module top(output logic o);
  enum logic {L0 = 1'b0, L1 = 1'b1} ov;
  assign ov = L1;
  assign o = ov;
endmodule
