module leaf (input logic x, input logic [2:0] y, output logic [5:0] o);
  typedef struct packed { logic h; logic [1:0] i; logic [2:0] a; } pick_t;
  pick_t pick [2];
  for (genvar k = 0; k < 2; k++) begin : g_leaf
    assign pick[k] = '{h: x, i: 2'(k), a: y};
  end
  assign o = pick[1];
endmodule
module dut (input logic x, input logic [2:0] y, output logic [5:0] o [2]);
  for (genvar g = 0; g < 2; g++) begin : gi
    leaf u (.x(x), .y(y), .o(o[g]));
  end
endmodule
