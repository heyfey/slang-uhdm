typedef struct packed { logic [3:0] a; } S;
module top(input logic [7:0] x, output logic [3:0] o);
  S st [2];
  for (genvar g = 0; g < 2; g++) begin : g_in
    assign st[g].a = x[g*4 +: 4];
  end
  assign o = st[0].a;
endmodule
