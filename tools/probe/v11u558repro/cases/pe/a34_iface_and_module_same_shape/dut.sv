interface ifc(.a(b));
  input b;
endinterface
module sub(.a(b));
  input b;
endmodule
module top(input logic x);
  ifc i0(.a(x));
  sub s0(.a(x));
endmodule
