extern module m(input logic [3:0] a, output logic b);
module top;
  logic [3:0] a;
  logic b;
  m i(.a(a), .b(b));
endmodule
