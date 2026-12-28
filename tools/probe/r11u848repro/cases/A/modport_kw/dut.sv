// task 848 grid A: kind modport, escaped name \int
interface ifc;
  logic a;
  modport \int (input a);
endinterface
module sub(ifc.\int p, output logic b);
  assign b = p.a;
endmodule
module top(input logic i, output logic o);
  ifc u ();
  assign u.a = i;
  sub s (.p(u), .b(o));
endmodule
