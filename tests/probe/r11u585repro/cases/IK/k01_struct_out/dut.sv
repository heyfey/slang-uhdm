interface bus;
  struct packed { logic [1:0] a; logic [5:0] b; } m;
  modport src (output m);
endinterface
module drv (bus.src q);
  assign q.m = 8'h12;
endmodule
module dut (output logic [7:0] o);
  bus x();
  drv d(.q(x));
  assign o = x.m;
endmodule
