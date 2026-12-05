interface bus_if;
  typedef logic [7:0] e_t;
  e_t [1:0][1:0] d;
endinterface
module dut (input logic [31:0] a, output logic [31:0] o);
  bus_if u();
  assign u.d = a;
  assign o = u.d;
endmodule
