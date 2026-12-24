module top (output logic o);
  logic [(2'd3 << 3):(2'd3 << 3)] r;
  assign o = r;
endmodule
