interface ifc;
  parameter d = 2;
  logic a, y;
  assign #(d) y = a;
endinterface
module top(input a, output y);
  ifc i0();
  assign i0.a = a;
  assign y = i0.y;
endmodule
