typedef struct packed { logic [3:0][3:0] f; } s_t;
module top (input logic [1:0][15:0] m, output s_t [1:0] o);
  localparam W = 1;
  localparam E = 2;
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i].f[E:W] = m[i][7:0];
  end
endmodule
