package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef struct packed { e_t [3:0] f; } s_t;
endpackage
module dut import p::*; (input logic clk, output s_t o);
  always_ff @(posedge clk) begin
    foreach (o.f[i]) o.f[i] <= B;
  end
endmodule
