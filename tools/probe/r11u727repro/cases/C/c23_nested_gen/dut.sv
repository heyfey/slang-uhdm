module dut (input logic x, input logic [2:0] y, output logic [5:0] o);
  typedef struct packed { logic h; logic [1:0] i; logic [2:0] a; } pick_t;
  pick_t pick [2][2];
  for (genvar j = 0; j < 2; j++) begin : g_o
    for (genvar k = 0; k < 2; k++) begin : g_i
      assign pick[j][k] = '{h: x, i: 2'(j + k), a: y};
    end
  end
  assign o = pick[1][1];
endmodule
