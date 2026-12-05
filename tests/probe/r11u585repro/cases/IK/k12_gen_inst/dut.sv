interface bus;
  struct packed { logic [1:0] a; logic [5:0] b; } m;
  modport snk (input m);
endinterface
module rcv (bus.snk q, output logic [7:0] o);
  assign o = q.m;
endmodule
module dut (output logic [7:0] o);
  bus x();
  if (1) begin : g
    rcv r(.q(x), .o(o));
  end
endmodule
