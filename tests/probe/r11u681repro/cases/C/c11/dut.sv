package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
endpackage
module sub #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t [3:0] arr; })
  (input logic [23:0] f, output logic o);
  bundle_t b;
  assign b = f;
  assign o = b.arr[1].v;
endmodule
module dut (input logic [23:0] f, output logic [2:0] o);
  for (genvar g = 0; g < 3; g++) begin : gb
    sub u (.f(f), .o(o[g]));
  end
endmodule
