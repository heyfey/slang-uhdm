// task 848 grid A: kind intf, escaped name \-x
interface \-x ;
  logic a;
endinterface
module top(input logic i, output logic o);
  \-x u ();
  assign u.a = i;
  assign o = u.a;
endmodule
