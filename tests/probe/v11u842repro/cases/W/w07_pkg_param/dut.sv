package pk;
  localparam logic [7:0] A = 8'hA0;
endpackage
module top(input logic b, output logic [7:0] o);
  assign o = $unsigned(pk::A + b);
endmodule
