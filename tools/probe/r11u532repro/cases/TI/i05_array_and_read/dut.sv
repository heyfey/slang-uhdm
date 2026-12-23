interface bi; logic v; modport host(input v); modport agent(output v); endinterface
module a #(parameter int N = 1) (bi.agent p, bi.host q [N]);
  always_comb p.v = 1'b0;
endmodule
module top; endmodule
