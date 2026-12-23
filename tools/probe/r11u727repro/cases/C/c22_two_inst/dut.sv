module leaf (input logic x, input logic [2:0] y, output logic [5:0] o);
  typedef struct packed { logic h; logic [1:0] i; logic [2:0] a; } pick_t;
  pick_t pick [4];
  for (genvar k = 0; k < 4; k++) begin : g_leaf
    assign pick[k] = '{h: x, i: 2'(k), a: y};
  end
  assign o = pick[1];
endmodule
module dut (input logic x, input logic [2:0] y, output logic [5:0] o1, o2, o3);
  leaf u1 (.x(x), .y(y), .o(o1));
  leaf u2 (.x(x), .y(y), .o(o2));
  leaf u3 (.x(x), .y(y), .o(o3));
endmodule
