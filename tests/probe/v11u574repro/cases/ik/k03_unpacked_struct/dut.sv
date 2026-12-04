interface pi;
  struct { logic [3:0] t; logic d; } h;
  modport user (input h);
endinterface
module ser (pi.user p, output logic [3:0] o);
  assign o = p.h.t;
endmodule
module dut (output logic [3:0] o);
  pi i();
  ser s(.p(i), .o(o));
endmodule
