// task 848 grid B: place ifcinst, name \9num
interface ifc;
  logic a;
endinterface
module top(input logic i, output logic o);
  ifc \9num ();
  assign \9num .a = i;
  assign o = \9num .a;
endmodule
