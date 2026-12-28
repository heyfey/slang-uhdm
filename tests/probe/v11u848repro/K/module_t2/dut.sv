// v848 grid K (kinds x texts parseName still threw on): kind module, escaped name \\
module \\ (input logic a, output logic b);
  assign b = a;
endmodule
module top(input logic i, output logic o);
  \\ u (.a(i), .b(o));
endmodule
