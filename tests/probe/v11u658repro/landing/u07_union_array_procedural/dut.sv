typedef union packed { logic [3:0] v; struct packed { logic [1:0] h; logic [1:0] l; } s; } u_t;
module top(input logic clk, input logic [3:0] d, output logic o);
  u_t a [4];
  always_ff @(posedge clk) begin
    a[0].v <= d;
    a[3].s.h <= d[1:0];
  end
  assign o = a[0].s.l[0] ^ a[3].v[3];
endmodule
