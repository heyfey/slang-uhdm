package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef struct packed { logic v; logic [1:0] pad; } e2_t;
endpackage
module sub #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t [3:0] arr; })
  (input logic [23:0] f, output logic o);
  bundle_t b;
  always_comb b = f;
  assign o = b.arr[1].v;
endmodule
module dut #(parameter bit EN = 1)(input logic [23:0] f, output logic o);
  if (EN) begin : g
    sub u(.f(f), .o(o));
  end
endmodule
