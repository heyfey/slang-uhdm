module top (input logic [(2'd3 << 3):0] a, output logic o);
  assign o = a[0];
endmodule
