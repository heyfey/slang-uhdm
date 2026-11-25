interface bi; logic v; logic r; modport agent(input v, output r); modport host(output v, input r); endinterface
module a(bi.agent p);
  bi l();
  always_comb begin
    l.v = p.v;
    p.r = l.r;
  end
endmodule
module top; endmodule
