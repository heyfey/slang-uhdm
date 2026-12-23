package pk;
  parameter logic [7:0] MASK = 8'hA5;
endpackage
module top(input logic [7:0] a, output logic [7:0] m);
  assign m = a & pk::MASK;
endmodule
