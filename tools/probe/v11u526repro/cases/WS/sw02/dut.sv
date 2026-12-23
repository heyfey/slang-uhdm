// package function building a wide struct: whole pattern, member writes on a local, self member write
package pk;
  typedef struct packed { logic [39:0] a; logic [31:0] b; logic [7:0] c; } cfg_t;
  function automatic cfg_t pat(int x);
    return '{a: 40'(x), b: 32'hCAFE_F00D, c: 8'(x + 1)};
  endfunction
  function automatic cfg_t loc(int x);
    cfg_t t;
    t = '0;
    t.a = 40'(x);
    t.c = 8'h5A;
    return t;
  endfunction
  function automatic cfg_t self(cfg_t c0);
    self = c0;
    self.b = 32'h1234_5678;
  endfunction
  localparam cfg_t P = pat(3);
  localparam cfg_t L = loc(7);
  localparam cfg_t S = self('{a: 40'd1, b: 32'd2, c: 8'd3});
endpackage
module top(output logic [79:0] y, output logic [79:0] z, output logic [79:0] w);
  assign y = pk::P;
  assign z = pk::L;
  assign w = pk::S;
endmodule
