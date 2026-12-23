package p;
  typedef struct packed { logic known; logic [6:0] bytes; } meta_t;
endpackage
module dut (input logic [7:0] c, output p::meta_t m);
  function automatic logic [6:0] nb(input logic [7:0] x);
    return x[6:0];
  endfunction
  function automatic p::meta_t mk(input logic [7:0] y);
    return '{known: y[7], bytes: nb(y)};
  endfunction
  always_comb m = mk(c);
endmodule
