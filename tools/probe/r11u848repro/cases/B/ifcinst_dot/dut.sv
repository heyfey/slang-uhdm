// task 848 grid B: place ifcinst, name \a.b
interface ifc;
  logic a;
endinterface
module top(input logic i, output logic o);
  ifc \a.b ();
  assign \a.b .a = i;
  assign o = \a.b .a;
endmodule
