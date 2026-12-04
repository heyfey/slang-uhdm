interface pi;
  union packed { logic [7:0] a; logic [7:0] b; } h;
  modport user (input h);
endinterface
module ser (pi.user p, output logic [7:0] o);
  assign o = p.h.a;
endmodule
module dut (output logic [7:0] o);
  pi i();
  ser s(.p(i), .o(o));
endmodule
