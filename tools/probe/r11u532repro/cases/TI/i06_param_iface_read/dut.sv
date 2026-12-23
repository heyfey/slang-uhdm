interface bi #(parameter int W = 4); logic [W-1:0] d; modport agent(input d); endinterface
module a(bi.agent p);
  logic [3:0] r;
  assign r = p.d;
endmodule
module top; endmodule
