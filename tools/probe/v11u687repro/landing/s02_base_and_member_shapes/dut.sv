module dut #(parameter int W = 4) (input logic clk, input logic s, input logic j, input logic c, input logic [3:0] d,
           output logic [33:0] o0, output logic [67:0] o1, output logic [35:0] o2, output logic [33:0] o3, o4, output logic [17:0] o5);
  localparam int L = 4;
  typedef struct packed {logic v; logic [1:0][7:0] k;} e_t;
  typedef struct packed {logic q; e_t n;} outer_t;
  typedef struct packed {logic v; logic [15:0] k;} flat_t;
  e_t [1:0] w0;
  e_t [1:0][1:0] w1;
  outer_t [1:0] w2;
  e_t [1:0] w3;
  e_t w4 [2];
  flat_t w5;
  always_comb begin
    w0 = '0;
    w0[s].k[j][c*W +: W] = d;
    w0[s].k[j][c*L +: L] = d;
  end
  always_comb begin
    w1 = '0;
    w1[s][j].k[c][3:0] = d;
  end
  always_comb begin
    w2 = '0;
    w2[s].n.k[j][c*4 +: 4] = d;
  end
  always_comb begin
    w3 = '0;
    {w3[s].k[j][3:0], w3[0].v} = {d, 1'b1};
  end
  always_comb begin
    w4[0] = '0; w4[1] = '0;
    w4[s].k[j][c*4 +: 4] = d;
  end
  always_comb begin
    w5 = '0;
    w5.k[c*4 +: 4] = d;
  end
  assign o0 = w0; assign o1 = w1; assign o2 = w2; assign o3 = w3; assign o4 = {w4[0][16:0], w4[1][16:0]}; assign o5 = {1'b0, w5};
endmodule
module top(input logic clk, input logic s, j, c, input logic [3:0] d, output logic [33:0] a0, a3, a4, b0, b3, b4,
           output logic [67:0] a1, b1, output logic [35:0] a2, b2, output logic [17:0] a5, b5);
  dut u0(clk, s, j, c, d, a0, a1, a2, a3, a4, a5);
  dut #(.W(2)) u1(clk, s, j, c, d, b0, b1, b2, b3, b4, b5);
endmodule
