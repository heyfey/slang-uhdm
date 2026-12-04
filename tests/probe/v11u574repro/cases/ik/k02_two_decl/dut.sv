interface pi;
  struct packed { logic [3:0] t; } h, g;
  modport user (input h, g);
endinterface
module ser (pi.user p, output logic [3:0] o);
  assign o = p.h.t ^ p.g.t;
endmodule
module dut (output logic [3:0] o);
  pi i();
  ser s(.p(i), .o(o));
endmodule
