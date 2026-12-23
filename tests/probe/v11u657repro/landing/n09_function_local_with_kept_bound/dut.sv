package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [6:0] d, output logic o);
  function automatic logic f(input logic [6:0] x);
    logic [$bits(pk::alias_t)-1:0] t = ~x;
    return t[0];
  endfunction
  assign o = f(d);
endmodule
