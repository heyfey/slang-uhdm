package pk;
  localparam int P = 255;
endpackage
module top (output logic [8-1:0] o);
  import pk::P;
  assign o = 8'(P) - 8'd1;
endmodule
