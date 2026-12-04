interface pi;
  struct packed { logic [3:0] t; } h;
  logic z;
  modport user (input z);
endinterface
module ser (pi.user p, output logic o);
  assign o = p.z;
endmodule
module dut (output logic o);
  pi i();
  ser s(.p(i), .o(o));
endmodule
