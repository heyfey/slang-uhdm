package pk;
  typedef struct packed {logic a; logic b;} p_t;
  typedef enum logic [1:0] {A, B, C} en_t;
endpackage
module dut import pk::*; (input logic clk, input logic [7:0] i, output logic [7:0] o0);
  typedef struct packed {logic a; logic b;} e_t;
  always_ff @(posedge clk) begin e_t [1:0] v [2]; v[0] = i[3:0]; v[1] = v[0]; o0 <= {v[0], v[1]}; end
endmodule
module top(input logic clk, input logic [7:0] i, output logic [7:0] a0, b0);
  dut u0(clk, i, a0);
  dut u1(clk, i, b0);
endmodule
