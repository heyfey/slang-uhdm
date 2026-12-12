package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } in_t;
  parameter in_t PA [2] = '{'{a: 4'h1, b: 4'h2}, '{a: 4'h3, b: 4'h4}};
  function automatic in_t mk(logic [3:0] x);
    in_t r;
    r = '{a: x, b: 4'h1};
    return r;
  endfunction
endpackage
module dut import pk::*; (input logic i, input logic [3:0] x, output in_t o0, o1, o2, o3, output in_t oa [2]);
  in_t v = '{a: 4'h5, b: 4'h6};
  in_t w [2];
  assign w = '{'{a: 4'h1, b: x}, '{a: x, b: 4'h2}};
  assign o0 = v;
  assign o1 = w[i];
  assign o2 = mk(x);
  always_comb o3 = '{a: x, b: PA[i].b};
  assign oa = '{'{default: '0}, '{a: 4'h7, b: 4'h8}};
endmodule
module top (input logic i, input logic [3:0] x, output pk::in_t a [4], output pk::in_t b [4], output pk::in_t aa [2], output pk::in_t ba [2]);
  dut x0 (i, x, a[0], a[1], a[2], a[3], aa);
  dut x1 (~i, ~x, b[0], b[1], b[2], b[3], ba);
endmodule
