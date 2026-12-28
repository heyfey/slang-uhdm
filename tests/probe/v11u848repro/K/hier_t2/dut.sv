// v848 grid K (kinds x texts parseName still threw on): kind hier, escaped name \\
module sub(input logic a, output logic b);
  logic \\ ;
  assign \\ = a;
  assign b = \\ ;
endmodule
module top(input logic i, output logic o, output logic o2);
  sub u (.a(i), .b(o));
  assign o2 = u.\\ ;
endmodule
