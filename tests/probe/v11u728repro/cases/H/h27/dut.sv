package p;
  typedef struct packed { logic [3:0][7:0] Tab; logic [15:0] RO; logic [1:0][1:0][3:0] Cube; int unsigned n; } s_t;
  localparam s_t C = '{Tab: {8'hA5, 8'h3C, 8'hF0, 8'h0F}, RO: 16'h00A5, Cube: 16'h1234, n: 4};
  function automatic s_t bld(s_t c);
    bld = c;
    bld.RO = c.RO | 16'h1000;
  endfunction
  localparam s_t CF = bld(C);
endpackage
module dut (input p::s_t S, input logic [1:0] r, input logic [7:0] s, input logic [3:0] v [2], output logic o);
  assign o = S.Cube[r[0]][s[0]][s[2:1]];
endmodule
