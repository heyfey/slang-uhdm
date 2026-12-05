package p;
  typedef struct packed { logic known; logic [6:0] bytes; } meta_t;
  function automatic logic [6:0] nb(input logic [7:0] c);
    return c[6:0];
  endfunction
  function automatic logic [7:0] mk(input logic [7:0] c);
    return {c[7], nb(c)};
  endfunction
endpackage
module dut (input logic [7:0] c, output logic [7:0] m);
  always_comb m = p::mk(c);
endmodule
