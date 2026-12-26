// § std2023Default833 pair (v11u833): `class automatic` beside a `union soft`; 1800-2017 rejects `soft`, the 1800-2023 reading rejects `automatic`
module top(input logic [7:0] a, output logic [7:0] o, output int p);
  typedef union soft { logic [7:0] w; logic [3:0] n; } u_t;
  class automatic C;
    int x = 4;
  endclass
  u_t u;
  assign u.w = a;
  assign o = u.w;
  initial begin C c = new; p = c.x; end
endmodule
