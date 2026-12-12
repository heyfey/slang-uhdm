package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef logic [3:0] word_t;
endpackage
module sub #(parameter int N = 4)
  (input logic [23:0] f, output logic o);
  typedef struct packed { logic [7:0] hdr; ap::entry_t [N-1:0] arr; } bundle_t;
  bundle_t b;
  assign b = f;
  assign o = b.arr[1].v;
endmodule
module dut(input logic [23:0] f, output logic [2:0] o);
  for (genvar g = 0; g < 3; g++) begin : gb
    sub #(.N(g + 2)) u(.f(f), .o(o[g]));
  end
endmodule
