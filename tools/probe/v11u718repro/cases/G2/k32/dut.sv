package pa;
  typedef logic [3:0] v_t;
  typedef v_t w_t;
  typedef enum logic [3:0] { E0 = 4'd0, E5 = 4'd5, E9 = 4'd9 } e_t;
  typedef struct packed { logic [1:0] h; logic [1:0] l; } s_t;
  function automatic w_t fa(int unsigned n);
    automatic w_t r;
    r = '0;
    for (int unsigned i = 0; i < 4; i++) r[i] = (i < n);
    return r;
  endfunction
  function automatic s_t fs(int unsigned n);
    automatic s_t r;
    r = '0;
    r.l = n[1:0];
    r.h = ~n[1:0];
    return r;
  endfunction
  function automatic e_t fe(int unsigned n);
    automatic e_t r;
    r = E0;
    if (n > 2) r = E9; else if (n > 0) r = E5;
    return r;
  endfunction
endpackage
module one (output logic [3:0] a, b, c, d);
  localparam pa::w_t A = pa::fa(2);
  localparam pa::w_t B = pa::fa(4);
  localparam pa::s_t C = pa::fs(1);
  localparam pa::e_t D = pa::fe(3);
  assign a = A;
  assign b = B;
  assign c = C;
  assign d = D;
endmodule
module two (output logic [3:0] a);
  localparam pa::w_t A = pa::fa(2);
  assign a = A;
endmodule
module top (output logic [3:0] a, b, c, d, e);
  one u1 (.a(a), .b(b), .c(c), .d(d));
  two u2 (.a(e));
endmodule
