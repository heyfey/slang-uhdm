package pk;
  parameter logic [3:0] N = 4'hA;
endpackage
module m import pk::*; (input logic [31:0] a, output logic [31:0] y);
  localparam logic [3:0] N = pk::N;
  for (genvar i = 0; i < 4; i++) begin : g
    assign y[i] = N[i];
  end
  assign y[31:4] = a[31:4];
endmodule
module top (input logic [31:0] a, output logic [31:0] y, output logic [31:0] y2);
  m u (.a(a), .y(y));
endmodule
