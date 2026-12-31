module leaf(input logic a, output logic y);
  assign y = a;
endmodule
module leaf(input logic a, input logic b, output logic y);
  assign y = a & b;
endmodule
module top(input logic a, output logic y);
  leaf u(.a(a), .y(y));
endmodule
