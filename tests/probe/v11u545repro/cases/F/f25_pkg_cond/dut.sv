package pk;
  localparam bit EN = 1'b0;
endpackage
module top (input logic [7:0] x, output logic [7:0] o);
  assign o = pk::EN ? x + 8'd1 : 8'h7E;
endmodule
