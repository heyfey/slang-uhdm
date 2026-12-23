module sub (input logic a, output logic y);
  assign w = a;
  assign y = w;
endmodule
module top (input logic a, output logic y1, y2);
  sub s1(.a(a), .y(y1)); sub s2(.a(a), .y(y2));
endmodule
