module dut (input logic [3:0] hv, input logic x, output logic [2:0] o [4]);
  typedef struct packed { logic h; logic [1:0] i; } pick_t;
  localparam int P = 1;
  pick_t p [4];
  if (1) begin : gp
    assign p[0] = '{h: hv[0], i: 2'(P)};
  end
  for (genvar k = 0; k < 4; k++) begin : g
    assign o[k] = p[k];
  end
endmodule
