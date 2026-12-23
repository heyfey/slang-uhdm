package p;
  typedef bit [3:0] f_t;
  typedef logic [7:0] b_t;
  typedef enum bit [1:0] {R0, R1, R2} r_e;
  parameter f_t A = (1 << 1);
  parameter f_t E = (1 << 2);
  parameter f_t B = E + 2;
  parameter f_t C = A | E;
  parameter b_t W = 8'h10 + A;
  parameter b_t X = {4'h1, 4'hx};
  parameter r_e K = R2;
  parameter int N = 5;
  class c;
    function int pick(f_t x, b_t y);
      case (x)
        A: return 1;
        B, C: return 2;
        default: return 0;
      endcase
      casez (y)
        W: return 3;
        X: return 4;
      endcase
    endfunction
  endclass
endpackage
import p::*;
class u;
  function int sel(r_e r, int n);
    case (r)
      K: return 1;
      default: return 0;
    endcase
    case (n)
      N: return 2;
    endcase
    if (n == N) return 3;
  endfunction
endclass
module top;
  c h = new;
  u g = new;
  function int m(f_t x);
    case (x)
      A: return 1;
      B: return 2;
    endcase
    return 0;
  endfunction
  initial $display(m(1), h.pick(1, 2), g.sel(R0, 1));
endmodule
