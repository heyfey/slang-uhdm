module sub #(parameter logic [2:0][31:0] P = '{default: 0}) ();
endmodule
module top;
  localparam logic [2:0][31:0] R = '{default: 32'd9};
  sub #(.P(R)) u();
endmodule
