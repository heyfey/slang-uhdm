package pk;
  typedef logic [31:0] w_t;
  typedef logic [7:0] b_t;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
  typedef enum logic [1:0] {E0, E1, E2} en_t;
  function automatic w_t f(input w_t a);
    automatic w_t s;
    automatic w_t t;
    automatic b_t u;
    s = 32'h11111111;
    t = 32'h2;
    u = 8'h5;
    t = s + 32'd3;
    return s ^ a ^ t ^ {24'b0, u};
  endfunction
  function automatic st_t g(input st_t a);
    st_t r;
    r = 8'h3c;
    r.hi = 4'h1;
    return r ^ a;
  endfunction
  function automatic en_t h(input en_t a);
    en_t r;
    r = E1;
    if (a == E1) r = E2;
    return r;
  endfunction
  function automatic w_t loop(input w_t a);
    w_t acc;
    acc = 32'h0;
    for (int i = 0; i < 4; i++) acc = acc + 32'h1;
    return acc ^ a;
  endfunction
  task automatic tk(input w_t a, output w_t o);
    w_t s;
    s = 32'hff;
    o = s & a;
  endtask
  localparam w_t C = f(32'h1);
endpackage
module dut import pk::*; (input w_t a, input st_t s, input en_t e, output w_t y0, y1, y2, y3, y4, output st_t ys, output en_t ye);
  function automatic w_t mf(input w_t x);
    w_t m;
    m = 32'h77;
    return m | x;
  endfunction
  assign y0 = f(a);
  assign y1 = loop(a) ^ f(~a);
  assign y2 = C;
  assign y3 = mf(a);
  always_comb tk(a, y4);
  assign ys = g(s);
  assign ye = h(e);
endmodule
module top (input logic [31:0] a, input logic [7:0] s, input pk::en_t e, output logic [31:0] o [2][5], output logic [7:0] os [2], output pk::en_t oe [2]);
  for (genvar k = 0; k < 2; k++) begin : g
    dut u (.a(a), .s(s), .e(e), .y0(o[k][0]), .y1(o[k][1]), .y2(o[k][2]), .y3(o[k][3]), .y4(o[k][4]), .ys(os[k]), .ye(oe[k]));
  end
endmodule
