package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef logic [3:0] word_t;
endpackage
module dut #(parameter int N = 4)
  (input logic [23:0] f, output logic o);
  for (genvar g = 0; g < 3; g++) begin : gb
    typedef struct packed { logic [7:0] hdr; ap::entry_t [N-1:0] arr; } bundle_t;
    bundle_t b;
  end
  assign o = gb[1].b.arr[1].v;
endmodule
