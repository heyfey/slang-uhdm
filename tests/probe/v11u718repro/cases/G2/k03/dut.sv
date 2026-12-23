package pg;
  typedef logic [7:0] w_t;
  function automatic w_t width(int unsigned k);
    automatic w_t r;
    r = '0;
    for (int unsigned i = 0; i <= k; i++) r[i] = 1'b1;
    return r;
  endfunction
endpackage
module cell_m #(parameter pg::w_t M = '0) (input logic [7:0] i, output logic [7:0] o);
  assign o = i & M;
endmodule
module top (input logic [7:0] i, output logic [7:0] o);
  localparam pg::w_t BASE = pg::width(1);
  cell_m #(.M(BASE)) c (.i(i), .o(o));
endmodule
