interface pi;
  struct packed { logic [3:0] t; } h;
  modport user (input h);
endinterface
module ser (pi.user p, output logic [3:0] o);
  assign o = p.h.t;
endmodule
module dut (output logic [3:0] o1, o2);
  pi i();
  pi j();
  ser s1(.p(i), .o(o1));
  ser s2(.p(j.user), .o(o2));
endmodule
