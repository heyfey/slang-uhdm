typedef struct packed { logic [31:0] addr; logic v; } s_t;
module top #(parameter int unsigned DW = 64) (input s_t r, output logic [31:0] o);
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
  localparam int unsigned SW = DW / 8;
  always_comb o = r.addr[iw(SW) -: iw(SW)];
endmodule
