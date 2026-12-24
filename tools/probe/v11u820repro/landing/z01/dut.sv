package util_pkg;
  function automatic integer vbits(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
  function automatic int pick(int a, int b);
    return (a > b) ? 3 : 7;
  endfunction
endpackage
package cfg_pkg;
  import util_pkg::*;
  parameter int unsigned N = 5;
  parameter int unsigned SelLen = util_pkg::vbits(N);
  parameter int unsigned One = vbits(1);
  localparam int Pk = pick(2, 1);
  typedef logic [SelLen-1:0] sel_t;
endpackage
module leaf import util_pkg::*; #(parameter int W = 1) (input logic [7:0] a, output logic [7:0] o);
  localparam int unsigned L = vbits(W);
  function automatic int own(int x);
    return (x == 0) ? 4 : 9;
  endfunction
  logic [7:0] t;
  assign t = 8'(own(0) + own(W));
  assign o = a + 8'(vbits(1)) + t + 8'(pick(1, 2)) + 8'(L);
endmodule
module y01 (input logic [7:0] a, output logic [7:0] o0, o1, output cfg_pkg::sel_t s);
  leaf u0 (a, o0);
  leaf #(4) u1 (a, o1);
  assign s = cfg_pkg::sel_t'(cfg_pkg::One);
endmodule
