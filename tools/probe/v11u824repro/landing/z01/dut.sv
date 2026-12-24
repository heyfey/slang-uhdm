interface bus_if #(parameter int W = 8) (input logic clk);
  logic [W-1:0] d;
  logic v;
  logic r;
  modport src (output d, output v, input r);
  modport snk (input d, input v, output r);
  modport mon (input d, input v, input r);
endinterface
module never_a #(parameter int P, parameter int Q = 2) (
  bus_if.mon m, input logic [Q-1:0] k, output logic o);
  logic t;
  assign o = m.v & k[0];
  always_comb t = m.r | m.d[0];
endmodule
module never_b #(parameter int unsigned N) (
  bus_if.snk s, bus_if.src q, output logic [3:0] c);
  assign s.r = q.r;
  assign q.d = s.d;
  assign q.v = s.v;
  always_ff @(posedge s.clk) if (s.v && s.r) c <= c + 4'd1;
endmodule
module used (bus_if.snk s, output logic [7:0] o);
  assign s.r = 1'b1;
  assign o = s.v ? s.d : 8'h0;
endmodule
module top(input logic clk, output logic [7:0] o);
  bus_if b (clk);
  assign b.d = 8'h5a;
  assign b.v = 1'b1;
  used u (.s(b), .o(o));
endmodule
