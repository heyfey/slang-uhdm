extern module ext(input logic a, output logic y);
module ext(input logic a, output logic y);
  logic t;
  assign t = ~a;
  assign y = t;
endmodule
module top(input logic a, output logic y);
  ext u(.a(a), .y(y));
endmodule
