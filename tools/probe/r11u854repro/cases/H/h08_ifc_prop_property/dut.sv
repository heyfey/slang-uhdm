interface ifc(input logic clk, a, b);
  property p(x, property q);
    x |-> q;
  endproperty
  a1: assert property (@(posedge clk) p(a, b));
endinterface

module top(input logic clk, a, b);
  ifc u(clk, a, b);
endmodule
