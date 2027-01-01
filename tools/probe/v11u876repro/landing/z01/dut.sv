// landing 876 z01: a paste that starts a one-line macro body and one after a blank
`define DECL(n) ``n``_q
`define PAR(p) parameter integer ``p``_width = 4
module top #(`PAR(data), `PAR(addr)) (input clk, input [3:0] d, output reg [3:0] `DECL(out));
  reg [3:0] `DECL(mid);
  always @(posedge clk) begin `DECL(mid) <= d; `DECL(out) <= `DECL(mid); end
endmodule
