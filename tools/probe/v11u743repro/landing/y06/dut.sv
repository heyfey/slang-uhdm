package types_pkg;
  typedef struct packed { int unsigned n; bit odd; } user_t;
  typedef struct packed { logic [3:0][7:0] tab; int unsigned a; } full_t;
endpackage
package user_pkg;
  localparam types_pkg::user_t U = '{n: 3, odd: 1'b1};
endpackage
package make_pkg;
  function automatic types_pkg::full_t make(types_pkg::user_t u);
    types_pkg::full_t r;
    r.tab[0] = u.odd ? 8'd1 : 8'd2;
    r.tab[1] = 8'd7;
    r.tab[3:2] = (u.n == 3) ? 16'hBEEF : 16'h0;
    r.a = (u.n > 2) ? u.n : 2;
    return r;
  endfunction
endpackage
module dut (output logic [7:0] o);
  parameter types_pkg::full_t Cfg = make_pkg::make(user_pkg::U);
  assign o = Cfg.tab[0];
endmodule
