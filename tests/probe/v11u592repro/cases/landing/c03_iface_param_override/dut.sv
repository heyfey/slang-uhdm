interface ifc #(parameter real R = 3) ();
  real x;
  initial x = R;
endinterface
module top;
  ifc #(.R(9)) i();
endmodule
