package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef struct packed { logic v; logic [1:0] pad; } e2_t;
endpackage
module sub #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t e; })
  (input logic [11:0] f, output logic o);
  bundle_t b;
  always_comb b = f;
  assign o = b.e.v;
endmodule
module dut(input logic [11:0] f, output logic [2:0] o);
  for (genvar g = 0; g < 3; g++) begin : gb
    sub u(.f(f), .o(o[g]));
  end
endmodule
