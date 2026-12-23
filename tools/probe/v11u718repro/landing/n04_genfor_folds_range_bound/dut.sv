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
module top (input logic [7:0] i, output logic [7:0] o [3], output logic [7:0] z);
  localparam pg::w_t BASE = pg::width(1);
  for (genvar k = 0; k < 3; k++) begin : g
    localparam pg::w_t M = pg::width(k);
    if (M[1]) begin : wide
      cell_m #(.M(M)) c (.i(i), .o(o[k]));
    end else begin : narrow
      cell_m #(.M(BASE)) c (.i(i), .o(o[k]));
    end
  end
  logic [BASE[1:0]:0] t;
  assign t = i[BASE[1:0]:0];
  assign z = {4'b0, t};
endmodule
