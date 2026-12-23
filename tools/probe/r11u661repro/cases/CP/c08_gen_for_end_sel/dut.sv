module top(input logic [15:0] a, output logic [15:0] q);
  typedef struct packed { logic [7:0] x; logic [7:0] y; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  for (genvar i = 0; i < 2; i++) begin : g
    l_t l;
    assign l = {a, a};
    assign q[i] = l.ops[1][0];
  end
endmodule
