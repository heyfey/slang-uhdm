package pk;
  localparam integer P = -3;
endpackage
module top (output logic [8-1:0] o);
  assign o = 8'(pk::P) + 8'd1;
endmodule
