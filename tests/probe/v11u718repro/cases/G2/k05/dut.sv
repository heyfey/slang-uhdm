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
  for (genvar k = 0; k < 1; k++) begin : g
    localparam pg::w_t M = pg::width(k);
  end
  assign o = '0;
endmodule
