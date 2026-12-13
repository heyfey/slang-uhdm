package pg;
  typedef logic [7:0] w_t;
  function automatic w_t width(int unsigned k);
    automatic w_t r;
    r = '0;
    for (int unsigned i = 0; i <= k; i++) r[i] = 1'b1;
    return r;
  endfunction
endpackage
module top (input logic [7:0] i, output logic [7:0] o);
  localparam pg::w_t BASE = pg::width(1);
  logic [BASE[1:0]:0] t;
  assign t = '0;
  assign o = '0;
endmodule
