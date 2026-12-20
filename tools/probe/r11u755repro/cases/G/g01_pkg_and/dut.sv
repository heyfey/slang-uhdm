package pk;
  localparam int A = 1;
  localparam bit W = A != 0;
  localparam bit U = W && (A != 1);
endpackage
module top (output logic [1:0] o);
  assign o[1] = pk::W;
  assign o[0] = pk::U;
endmodule
