package pk;
  parameter logic [3:0] N = 4'hA;
endpackage
module m import pk::*; (input logic [31:0] a, output logic [31:0] y);
  localparam logic [3:0] N = pk::N;
  if (1) begin : g
    assign y = a + N;
  end
endmodule
module top (input logic [31:0] a, output logic [31:0] y, output logic [31:0] y2);
  m u (.a(a), .y(y));
endmodule
