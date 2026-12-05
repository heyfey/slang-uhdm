interface bus (input logic clk);
  struct packed { logic [1:0] a; logic [5:0] b; } m;
  modport snk (input m, input clk);
endinterface
module rcv (bus.snk q, output logic [7:0] o);
  assign o = q.m;
endmodule
module dut (input logic clk, output logic [7:0] o);
  bus x(.clk(clk));
  rcv r(.q(x), .o(o));
endmodule
