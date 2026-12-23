typedef union packed { logic [3:0] v; struct packed { logic [1:0] h; logic [1:0] l; } s; } u_t;
module top(input logic [3:0] d, output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    u_t a [2];
    assign a[0].v = d;
    assign o[i] = a[0].s.h[0];
  end
endmodule
