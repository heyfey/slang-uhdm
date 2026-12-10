package pk;
  parameter int N = 2;
endpackage
module top(input logic clk, input logic [3:0] d, output logic o);
  import pk::*;
  if (1) begin : g
    typedef struct packed { logic a; } in_t;
    typedef struct packed { in_t [N-1:0] arr; in_t one; } out_t;
    out_t v;
    assign v = d[2:0];
  end
  assign o = g.v.arr[1].a ^ g.v.one.a;
endmodule
