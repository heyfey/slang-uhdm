interface bi; logic v; logic w; modport agent(input v, output w); endinterface
module a(bi.agent p);
  always_comb begin
    p.w = p.v;
  end
endmodule
module top; endmodule
