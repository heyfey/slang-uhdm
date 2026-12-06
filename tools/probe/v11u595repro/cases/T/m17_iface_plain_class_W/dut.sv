interface ifc #(parameter int W = 8);
  class A;
    bit [W-1:0] v;
  endclass
endinterface
module top;
  ifc #(4) u();
endmodule
