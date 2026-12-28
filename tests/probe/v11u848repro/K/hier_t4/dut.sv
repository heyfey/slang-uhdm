// v848 grid K (kinds x texts parseName still threw on): kind hier, escaped name \a#(=)
module sub(input logic a, output logic b);
  logic \a#(=) ;
  assign \a#(=) = a;
  assign b = \a#(=) ;
endmodule
module top(input logic i, output logic o, output logic o2);
  sub u (.a(i), .b(o));
  assign o2 = u.\a#(=) ;
endmodule
