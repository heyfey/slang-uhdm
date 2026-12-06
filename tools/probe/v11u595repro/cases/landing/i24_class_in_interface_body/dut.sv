interface ifc #(parameter int W = 4);
  class plain; logic [W-1:0] v; endclass
  class gen #(type T = int); T v; endclass
  gen #(byte) g;
  plain pl;
endinterface
module top; ifc f(); ifc #(8) f8(); endmodule
