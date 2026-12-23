// The indexed part select's base is a struct member.
typedef struct packed { logic [15:0] f; logic v; } s_t;
module dut(input s_t x, output logic [3:0] y [2]);
  for (genvar s = 0; s < 2; s++) begin : g
    assign y[s] = 4'(x.f[s*4 +: 4]);
  end
endmodule
