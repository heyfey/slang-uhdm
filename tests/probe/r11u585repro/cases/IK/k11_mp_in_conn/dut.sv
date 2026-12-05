interface bus;
  struct packed { logic [1:0] a; logic [5:0] b; } m;
  modport snk (input m);
endinterface
module rcv (interface q, output logic [7:0] o);
  assign o = q.m;
endmodule
module dut (output logic [7:0] o);
  bus x();
  rcv r(.q(x.snk), .o(o));
endmodule
