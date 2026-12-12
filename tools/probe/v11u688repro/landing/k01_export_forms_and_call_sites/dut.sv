package base_pkg;
  typedef logic [3:0] nib_t;
  typedef struct packed { logic a; logic [2:0] b; } st_t;
  typedef enum logic [1:0] { E0, E1, E2 } en_t;
  function automatic nib_t inc(nib_t x); return x + 4'd1; endfunction
  function automatic nib_t add(nib_t x, nib_t y); return x + y; endfunction
  function automatic st_t flip(st_t s); return ~s; endfunction
  function automatic en_t nxt(en_t e); return (e == E2) ? E0 : en_t'(e + 2'd1); endfunction
  task automatic tinc(input nib_t x, output nib_t y); y = x + 4'd1; endtask
endpackage
package mid_pkg;
  import base_pkg::*;
  export base_pkg::nib_t;
  export base_pkg::st_t;
  export base_pkg::en_t;
  export base_pkg::inc;
  export base_pkg::add;
  export base_pkg::flip;
  export base_pkg::nxt;
  export base_pkg::tinc;
  export base_pkg::E0;
  export base_pkg::E1;
  export base_pkg::E2;
endpackage
package top_pkg;
  import mid_pkg::*;
  export mid_pkg::nib_t;
  export mid_pkg::st_t;
  export mid_pkg::en_t;
  export mid_pkg::inc;
  export mid_pkg::add;
  export mid_pkg::flip;
  export mid_pkg::nxt;
  export mid_pkg::tinc;
  export mid_pkg::E0;
  export mid_pkg::E1;
  export mid_pkg::E2;
  function automatic nib_t twice(nib_t x); return inc(inc(x)); endfunction
endpackage
module dut import top_pkg::*; (input nib_t a, input st_t s, input en_t e,
                              output nib_t y0, y1, y2, y3, y4, output st_t ys, output en_t ye);
  function automatic nib_t loc(nib_t x); return inc(x); endfunction
  assign y0 = inc(a);
  assign y1 = add(a, inc(a));
  assign y2 = inc(a ^ 4'h3) + twice(a);
  always_comb y3 = loc(a);
  always_comb tinc(a, y4);
  assign ys = flip(s);
  assign ye = nxt(e);
endmodule
module top(input logic [3:0] a, input logic [3:0] s, input logic [1:0] e, output logic [3:0] o [3][5], output logic [3:0] os [3], output logic [1:0] oe [3]);
  import base_pkg::en_t;
  for (genvar k = 0; k < 3; k++) begin : g
    dut u(.a(a), .s(s), .e(en_t'(e)), .y0(o[k][0]), .y1(o[k][1]), .y2(o[k][2]), .y3(o[k][3]), .y4(o[k][4]), .ys(os[k]), .ye(oe[k]));
  end
endmodule
