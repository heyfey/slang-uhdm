interface ifc(output [7:0] o);
  parameter P = 4'b1x0x;
  assign o = P;
endinterface
module top(output [7:0] o);
  ifc i(o);
endmodule
