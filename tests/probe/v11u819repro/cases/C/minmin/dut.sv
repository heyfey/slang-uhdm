module top (output logic o);
  logic [((-(-4'd1)) << 1):((-(-4'd1)) << 1)] r;
  assign o = r;
endmodule
