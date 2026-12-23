// § pasteRunRunningLayout803
`define SEL(sig, sfx, W) sig``sfx````W
module top(input logic [3:0] s_a, output logic [1:0] o);
  assign o = `SEL(s, _a, [1:0]) & 2'b11;
endmodule
