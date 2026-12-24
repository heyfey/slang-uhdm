interface ifc #(parameter P = 3) ();
  logic [15:0] o;
  assign o = {1'b1 << P, 1'b0};
endinterface

module top(output [15:0] o);
  ifc #(.P(8)) i();
  assign o = i.o;
endmodule
