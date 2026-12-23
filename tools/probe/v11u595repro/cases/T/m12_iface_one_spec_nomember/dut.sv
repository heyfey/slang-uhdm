interface ifc;
  class A #(type T = int);
  endclass
  A#(bit) h;
endinterface
module top;
  ifc u();
endmodule
