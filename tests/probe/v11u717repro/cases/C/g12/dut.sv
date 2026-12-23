package pk;
  parameter int unsigned PQ = 16;
  function automatic int unsigned pf(input int unsigned n);
    return $clog2(n);
  endfunction
endpackage
typedef struct packed { logic [3:0] id; logic [31:0] addr; } ar_t;
module dut #(parameter int unsigned DW = 64) (input logic clk, input logic [31:0] r, input ar_t s,
  output logic [31:0] o, output logic [31:0] o2);
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
  function automatic int unsigned i2(input int unsigned n, input int unsigned m);
    return $clog2(n) + m;
  endfunction
  function automatic int unsigned h();
    return 4;
  endfunction
  localparam int unsigned SW = DW / 8;
  for (genvar t = 0; t < 2; t++) begin : g
    localparam int unsigned LL = SW * (t + 1);
    logic [31:0] q;
    always_comb q = r[iw(LL)-1:0];
  end
  assign o2 = g[1].q;
endmodule
module top (input logic clk, input logic [31:0] r, input ar_t s, output logic [31:0] o [4]);
  dut u0 (.clk(clk), .r(r), .s(s), .o(o[0]), .o2(o[1]));
  dut #(.DW(128)) u1 (.clk(clk), .r(r), .s(s), .o(o[2]), .o2(o[3]));
endmodule
