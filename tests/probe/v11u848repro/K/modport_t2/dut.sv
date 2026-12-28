// v848 grid K (kinds x texts parseName still threw on): kind modport, escaped name \\
interface ifc;
  logic a;
  modport \\ (input a);
endinterface
module sub(ifc.\\ p, output logic b);
  assign b = p.a;
endmodule
module top(input logic i, output logic o);
  ifc u ();
  assign u.a = i;
  sub s (.p(u), .b(o));
endmodule
