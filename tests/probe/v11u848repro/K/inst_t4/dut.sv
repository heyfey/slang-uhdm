// v848 grid K (kinds x texts parseName still threw on): kind inst, escaped name \a#(=)
module sub(input logic a, output logic b);
  assign b = a;
endmodule
module top(input logic i, output logic o);
  sub \a#(=) (.a(i), .b(o));
endmodule
