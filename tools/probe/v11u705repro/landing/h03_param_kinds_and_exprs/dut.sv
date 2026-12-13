localparam int UN = 2;
typedef struct packed { logic a; logic b; } us_t;
function automatic us_t [UN-1:0] uf(logic [3:0] x);
  us_t [UN-1:0] ul;
  ul = x;
  return ul;
endfunction
package p;
  parameter int N = 2;
  parameter int D = N * 2;
  parameter logic [3:0] V = 4'd2;
  parameter int unsigned U = 2;
  localparam int C = $clog2(4);
  typedef struct packed { logic a; logic b; } s_t;
  function automatic logic [7:0] f(logic [3:0] x);
    s_t [D-1:0] ld;
    s_t [V-1:0] lv;
    s_t [U-1:0] lu;
    s_t [C-1:0] lc;
    s_t [N*2-1:0] le;
    s_t [N:0] lz;
    s_t [N-1:0] init = x;
    static s_t [N-1:0] st;
    ld = {x, x};
    lv = x;
    lu = x;
    lc = x;
    le = ld;
    lz = {x[1:0], x};
    st = init;
    return ld ^ {4'b0, lv} ^ {4'b0, lu} ^ {4'b0, lc} ^ le ^ {2'b0, lz} ^ {4'b0, st};
  endfunction
  class cls;
    static function logic [3:0] cf(logic [3:0] x);
      s_t [N-1:0] cl;
      cl = x;
      return cl;
    endfunction
  endclass
endpackage
module top #(parameter int N = 3) (input logic [3:0] i, output logic [7:0] o, output logic [3:0] u);
  import p::s_t;
  function automatic logic [5:0] mf(logic [5:0] x);
    s_t [N-1:0] ml;
    ml = x;
    return ml;
  endfunction
  assign o = p::f(i) ^ {2'b0, mf({i, 2'b0})};
  assign u = uf(i);
endmodule
