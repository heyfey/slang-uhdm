// task 848 grid A: kind intf, escaped name \a[0]
interface \a[0] ;
  logic a;
endinterface
module top(input logic i, output logic o);
  \a[0] u ();
  assign u.a = i;
  assign o = u.a;
endmodule
