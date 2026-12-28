// task 848 grid A: kind modport, escaped name \9num
interface ifc;
  logic a;
  modport \9num (input a);
endinterface
module sub(ifc.\9num p, output logic b);
  assign b = p.a;
endmodule
module top(input logic i, output logic o);
  ifc u ();
  assign u.a = i;
  sub s (.p(u), .b(o));
endmodule
