module top (output logic o);
  logic [((-4'd0) << 1):((-4'd0) << 1)] r;
  assign o = r;
endmodule
