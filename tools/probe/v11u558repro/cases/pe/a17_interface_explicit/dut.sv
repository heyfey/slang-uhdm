interface ifc(.a(b));
  input b;
  logic c;
endinterface
module top(input logic x);
  ifc i0(.a(x));
endmodule
