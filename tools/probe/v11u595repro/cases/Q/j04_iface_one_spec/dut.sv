interface ifc;
  class A #(type T = int);
    T v;
  endclass
  A#(bit) h;
endinterface
module top;
  ifc u();
endmodule
