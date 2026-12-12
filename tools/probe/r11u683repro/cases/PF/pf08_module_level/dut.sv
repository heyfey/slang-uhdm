module dut (input logic [3:0] hv, input logic x, output logic [2:0] o [4]);
  typedef struct packed { logic h; logic [1:0] i; } pick_t;
  localparam int P = 1;
  pick_t p [4];
  assign p[0] = '{h: x, i: 2'(P)};
  assign p[1] = '{h: x, i: 2'(1)};
  assign p[2] = '{h: x, i: 2'd1};
  assign p[3] = '{h: x, i: 2'(P+1)};
  for (genvar k = 0; k < 4; k++) begin : g
    assign o[k] = p[k];
  end
endmodule
