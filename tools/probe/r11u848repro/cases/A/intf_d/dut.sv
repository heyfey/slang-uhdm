// task 848 grid A: kind intf, escaped name \9num
interface \9num ;
  logic a;
endinterface
module top(input logic i, output logic o);
  \9num u ();
  assign u.a = i;
  assign o = u.a;
endmodule
