module top(output logic [95:0] o);
  localparam logic [2:0][31:0] R = '{default: 32'd7};
  assign o = R;
endmodule
