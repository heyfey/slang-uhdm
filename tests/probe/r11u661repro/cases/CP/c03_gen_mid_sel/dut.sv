module top(input logic [15:0] a, output logic [15:0] q);
  typedef struct packed { logic [7:0] x; logic [7:0] y; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  if (1) begin : g
    l_t l;
    assign l = {a, a};
    assign q = {l.ops[1].x, l.ops[0].y};
  end
endmodule
