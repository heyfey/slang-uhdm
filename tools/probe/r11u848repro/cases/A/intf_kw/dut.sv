// task 848 grid A: kind intf, escaped name \int
interface \int ;
  logic a;
endinterface
module top(input logic i, output logic o);
  \int u ();
  assign u.a = i;
  assign o = u.a;
endmodule
