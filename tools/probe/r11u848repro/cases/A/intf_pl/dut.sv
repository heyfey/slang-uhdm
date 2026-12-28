// task 848 grid A: kind intf, escaped name \abc
interface \abc ;
  logic a;
endinterface
module top(input logic i, output logic o);
  \abc u ();
  assign u.a = i;
  assign o = u.a;
endmodule
