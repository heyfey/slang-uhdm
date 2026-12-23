module top (input logic [7:0] x, output logic [7:0] o);
  localparam bit EN = 0;
  assign o = EN ? x : 8'h2A;
endmodule
