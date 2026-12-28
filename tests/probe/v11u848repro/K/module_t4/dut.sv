// v848 grid K (kinds x texts parseName still threw on): kind module, escaped name \a#(=)
module \a#(=) (input logic a, output logic b);
  assign b = a;
endmodule
module top(input logic i, output logic o);
  \a#(=) u (.a(i), .b(o));
endmodule
