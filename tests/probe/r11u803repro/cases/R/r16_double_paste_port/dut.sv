// § pasteRunRunningLayout803
`define CONN(port, sig, sfx, W) .port(sig``sfx````W``)
module sub (input logic [3:0] p, output logic [3:0] o);
  assign o = p;
endmodule
module top(input logic [3:0] s_a, output logic [3:0] o);
  sub u (`CONN(p, s, _a, [3:0]), .o(o));
endmodule
