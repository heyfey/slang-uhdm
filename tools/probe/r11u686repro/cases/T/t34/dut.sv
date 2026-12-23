package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef struct packed { logic v; logic [1:0] pad; } e2_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t e; })
  (input logic [11:0] f, output logic o);
  function automatic logic g(input bundle_t x);
    return x.e.v;
  endfunction
  bundle_t b;
  assign o = g(b);
endmodule
