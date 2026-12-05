package p;
  typedef struct packed { logic known; logic [6:0] bytes; } meta_t;
  function automatic logic [6:0] nb(input logic [7:0] x);
    return x[6:0];
  endfunction
  function automatic meta_t mk(input logic [7:0] c);
    return '{known: c[7], bytes: nb(c)};
  endfunction
endpackage
module dut (input logic [7:0] c, output p::meta_t m);
  always_comb m = p::mk(c);
endmodule
