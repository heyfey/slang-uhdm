package pk;
  localparam int P = 255;
endpackage
module top (output logic [8-1:0] o);
  localparam int Q = pk::P;
  assign o = 8'(Q) - 8'd1;
endmodule
