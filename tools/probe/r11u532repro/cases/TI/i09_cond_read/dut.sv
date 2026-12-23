interface bi; logic rd; logic wr; logic [1:0] a; modport agent(input rd, wr, a); endinterface
module a(input logic clk, bi.agent p);
  logic v;
  logic [1:0] q;
  always_comb begin
    v = (p.rd || p.wr) && clk;
    q = (p.rd) ? p.a : 2'b00;
  end
endmodule
module top; endmodule
