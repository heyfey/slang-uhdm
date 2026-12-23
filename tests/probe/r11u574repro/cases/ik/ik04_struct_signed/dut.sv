interface pi;
  struct packed signed { logic [3:0] t; logic [7:0] d; } h;
  logic z;
  modport user (input h, output z);
endinterface
module ser (pi.user p, output logic [3:0] o);
  assign o = p.h.t;
  assign p.z = 1'b0;
endmodule
module dut (output logic [3:0] o);
  pi i();
  ser s(.p(i), .o(o));
endmodule
