// task 848 grid A: kind intf, escaped name \$10
interface \$10 ;
  logic a;
endinterface
module top(input logic i, output logic o);
  \$10 u ();
  assign u.a = i;
  assign o = u.a;
endmodule
