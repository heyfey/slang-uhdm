// task 848 grid A: kind intf, escaped name \a::b
interface \a::b ;
  logic a;
endinterface
module top(input logic i, output logic o);
  \a::b u ();
  assign u.a = i;
  assign o = u.a;
endmodule
