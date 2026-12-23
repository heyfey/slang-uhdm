package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t [3:0] arr; })
  (input logic [23:0] f, output logic o);
  for (genvar g = 0; g < 3; g++) begin : gb
    bundle_t b;
    assign b = f;
  end
  assign o = gb[1].b.arr[1].v;
endmodule
