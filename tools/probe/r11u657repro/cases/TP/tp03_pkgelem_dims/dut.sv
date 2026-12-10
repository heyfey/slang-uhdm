package p;
  typedef struct packed { logic [7:0] payload; logic valid; } entry_t;
endpackage
module dut #(parameter type entry_t = p::entry_t, parameter int unsigned N = 4,
    localparam type bundle_t = struct packed { logic [3:0] hdr; p::entry_t [N-1:0] arr; })
  (input logic [3:0] h_i, output bundle_t b_o);
  assign b_o.hdr = h_i;
  assign b_o.arr = '0;
endmodule
