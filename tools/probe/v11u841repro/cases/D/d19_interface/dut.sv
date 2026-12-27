interface ifc(o);
  output o;
  bit o;
endinterface
module top;
  wire w;
  ifc i(.o(w));
endmodule
