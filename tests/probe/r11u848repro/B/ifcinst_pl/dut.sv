// task 848 grid B: place ifcinst, name \abc
interface ifc;
  logic a;
endinterface
module top(input logic i, output logic o);
  ifc \abc ();
  assign \abc .a = i;
  assign o = \abc .a;
endmodule
