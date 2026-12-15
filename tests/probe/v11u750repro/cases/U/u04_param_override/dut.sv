package pk;
  parameter logic [3:0] N = 4'hA;
endpackage
module c #(parameter logic [3:0] P = 0) (input logic [3:0] p, output logic [31:0] o);
  assign o = p + P;
endmodule
module m import pk::*; (input logic [31:0] a, output logic [31:0] y);
  localparam logic [3:0] N = pk::N;
  c #(.P(N)) ch (.p(a[3:0]), .o(y));
endmodule
module top (input logic [31:0] a, output logic [31:0] y, output logic [31:0] y2);
  m u (.a(a), .y(y));
endmodule
