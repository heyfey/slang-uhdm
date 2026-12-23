interface pi;
  struct packed { logic [3:0] t; } h;
  modport user (input h);
endinterface
module ser (interface p, output logic [3:0] o);
  assign o = p.h.t;
endmodule
module dut (output logic [3:0] o);
  pi i();
  ser s(.p(i.user), .o(o));
endmodule
