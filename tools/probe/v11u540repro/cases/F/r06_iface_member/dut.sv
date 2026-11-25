typedef struct packed { logic a; logic b; } e_t;
interface bus_if;
  e_t [3:0] f;
endinterface
module dut (input logic d, output logic y);
  bus_if b ();
  always_comb begin
    foreach (b.f[i]) b.f[i].a = d;
  end
  assign y = b.f[0].a;
endmodule
