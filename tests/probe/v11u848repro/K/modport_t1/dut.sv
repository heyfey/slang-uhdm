// v848 grid K (kinds x texts parseName still threw on): kind modport, escaped name \a[\b]
interface ifc;
  logic a;
  modport \a[\b] (input a);
endinterface
module sub(ifc.\a[\b] p, output logic b);
  assign b = p.a;
endmodule
module top(input logic i, output logic o);
  ifc u ();
  assign u.a = i;
  sub s (.p(u), .b(o));
endmodule
