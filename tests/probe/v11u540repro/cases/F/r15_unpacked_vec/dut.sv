typedef struct { logic [3:0] f [4]; } s_t;
module dut (input logic [3:0] d, output logic [3:0] q);
  s_t v;
  always_comb begin
    foreach (v.f[i]) v.f[i] = d;
  end
  assign q = v.f[2];
endmodule
