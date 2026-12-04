interface pi;
  struct packed { struct packed { logic [1:0] x; } in; logic [3:0] t; } h;
  modport user (input h);
endinterface
module ser (pi.user p, output logic [1:0] o);
  assign o = p.h.in.x;
endmodule
module dut (output logic [1:0] o);
  pi i();
  ser s(.p(i), .o(o));
endmodule
