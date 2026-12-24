package p;
  parameter int K = 4;
  parameter K2 = 4'd3;
  typedef logic [2:0] td_t;
  parameter td_t KT = 3'd5;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  parameter st_t KS = '{a: 4'd1, b: 4'd2};
  parameter string KSTR = "hi";
  parameter logic [7:0] KA [2] = '{8'd1, 8'd2};
  localparam int LM = 9;
  parameter type T = logic [5:0];
  typedef enum {E0, E1} en_t;
  function automatic int f(int x); return x + 1; endfunction
  class pc; int z; endclass
endpackage
import p::KSTR;
import p::*;
class C;
  string x = KSTR;
endclass
module top(output int o);
  C c;
  assign o = 1;
endmodule
