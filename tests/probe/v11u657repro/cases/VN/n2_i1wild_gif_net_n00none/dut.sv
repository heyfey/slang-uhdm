package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  parameter logic [6:0] PP = 7'd5;
endpackage
module top(input logic [6:0] d, output logic o);
  parameter logic [6:0] PD = 7'd5;
  import pk::*;
  function automatic logic [6:0] f(input logic [6:0] x);
    return x ^ 7'h1;
  endfunction
  if (1) begin : g
    wire [$bits(pk::alias_t)-1:0] m;
    assign m = d;
  end
  assign o = g.m[1];
endmodule
