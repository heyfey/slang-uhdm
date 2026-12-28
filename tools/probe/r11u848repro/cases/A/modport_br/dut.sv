// task 848 grid A: kind modport, escaped name \a[0]
interface ifc;
  logic a;
  modport \a[0] (input a);
endinterface
module sub(ifc.\a[0] p, output logic b);
  assign b = p.a;
endmodule
module top(input logic i, output logic o);
  ifc u ();
  assign u.a = i;
  sub s (.p(u), .b(o));
endmodule
