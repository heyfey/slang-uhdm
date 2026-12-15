package pk;
  parameter logic [3:0] N = 4'hA;
endpackage
module m import pk::*; (input logic [31:0] a, output logic [31:0] y, output logic [3:0] y4);
  localparam logic [3:0] N = pk::N;
  assign y = {28'b0, N};
  assign y4 = a[3:0];
endmodule
module top (input logic [31:0] a, output logic [31:0] y, output logic [3:0] y4);
  m u (.a(a), .y(y), .y4(y4));
endmodule
