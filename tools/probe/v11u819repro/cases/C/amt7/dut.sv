module top (output logic o);
  logic [(4'd1 << 2'd7):(4'd1 << 2'd7)] r;
  assign o = r;
endmodule
