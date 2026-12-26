// system functions on a typedef, a struct, an enum and an array: kept as
// a call or folded to a constant, by the place they stand at
package pk;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pair_t;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  typedef logic [2:0][7:0] arr_t;
  parameter int PB = $bits(pair_t);
endpackage
module top import pk::*; #(parameter int N = $bits(pair_t), parameter int M = $size(arr_t))
            (input pair_t p, input arr_t v, output logic [$bits(pair_t)-1:0] o,
             output int q, output int r, output e_t e);
  localparam int L1 = $bits(e_t);
  localparam int L2 = $left(arr_t);
  localparam int L3 = $high(arr_t, 2);
  localparam int L4 = $dimensions(arr_t);
  localparam e_t L5 = E2;
  logic [$clog2(N)-1:0] idx;
  logic [PB-1:0] flat;
  assign flat = p;
  assign o = flat;
  assign q = $bits(v) + $size(v) + N + M;
  assign r = L1 + L2 + L3 + L4;
  assign e = e_t'(idx[1:0]);
  assign idx = $bits(p.hi);
endmodule
