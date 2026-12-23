package pk;
  parameter int N = 10;
endpackage
module m import pk::*; (input logic [31:0] a, output logic [31:0] y);
  localparam int N = pk::N;
  if (1) begin : g
    assign y = N;
  end
endmodule
module top (input logic [31:0] a, output logic [31:0] y, output logic [31:0] y2);
  m u (.a(a), .y(y));
endmodule
