package mp;
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
endpackage
import mp::iw;
typedef struct packed { logic [31:0] addr; logic v; } s_t;
module top #(parameter int unsigned DW = 64) (input s_t r, output logic [31:0] o);
  localparam int unsigned SW = DW / 8;
  for (genvar t = 0; t < 1; t++) begin : g
    always_comb begin
      o = r.addr[31 -: iw(SW)];
    end
  end
endmodule
