module top (output logic o);
  logic [(2'd7 << 3):(2'd7 << 3)] r;
  assign o = r;
endmodule
