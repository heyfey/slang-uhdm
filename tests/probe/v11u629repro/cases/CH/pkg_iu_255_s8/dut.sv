package pk;
  localparam int unsigned P = 255;
endpackage
module top (output logic [8-1:0] o);
  assign o = 8'(pk::P) - 8'd1;
endmodule
