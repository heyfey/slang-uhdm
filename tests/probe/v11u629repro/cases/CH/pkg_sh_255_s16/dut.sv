package pk;
  localparam shortint P = 255;
endpackage
module top (output logic [16-1:0] o);
  assign o = 8'(pk::P) - 8'd1;
endmodule
