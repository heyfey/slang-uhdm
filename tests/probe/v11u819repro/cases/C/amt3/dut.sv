module top (output logic o);
  logic [(4'd1 << 2'd3):(4'd1 << 2'd3)] r;
  assign o = r;
endmodule
