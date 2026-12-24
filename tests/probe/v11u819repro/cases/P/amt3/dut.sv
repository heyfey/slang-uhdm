module top (input logic [(4'd1 << 2'd3):0] a, output logic o);
  assign o = a[0];
endmodule
