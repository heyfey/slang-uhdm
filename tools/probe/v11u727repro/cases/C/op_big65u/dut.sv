module dut (input logic x, input logic [2:0] y, output logic [68:0] o);
  typedef struct packed { logic h; logic [64:0] i; logic [2:0] a; } pick_t;
  pick_t pick [4];
  for (genvar k = 0; k < 4; k++) begin : g_leaf
    assign pick[k] = '{h: x, i: 65'(65'h1_FFFF_FFFF_FFFF_FFFF + k), a: y};
  end
  assign o = pick[1];
endmodule
