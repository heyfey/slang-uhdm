// § std2023Default833 pair (v11u833): `class automatic` beside a `union packed`; 1800-2017 reads both, the law does not fire
module top(input logic [7:0] a, output logic [7:0] o, output int p);
  typedef union packed { logic [7:0] w; logic [7:0] n; } u_t;
  class automatic C;
    int x = 4;
  endclass
  u_t u;
  assign u.w = a;
  assign o = u.w;
  initial begin C c = new; p = c.x; end
endmodule
