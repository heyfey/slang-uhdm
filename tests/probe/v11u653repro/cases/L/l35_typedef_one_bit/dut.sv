module top(output logic o);
  typedef enum logic {L0 = 1'b0, L1 = 1'b1} l_t;
  l_t ov;
  assign ov = L1;
  assign o = ov;
endmodule
