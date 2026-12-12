module dut(input logic clk, input logic s, input logic j, input logic c, input logic [3:0] d,
           output logic [17:0] o0, output logic [65:0] o1, output logic [3:0] o2, output logic [33:0] o3, o4);
  typedef struct packed {logic v; logic [7:0] k;} m1_t;
  typedef struct packed {logic v; logic [1:0][1:0][7:0] k;} m3_t;
  typedef struct packed {logic v; logic [1:0][7:0] k;} e_t;
  m1_t [1:0] w0;
  m3_t [1:0] w1;
  e_t [1:0] w2, w3, w4;
  always_comb begin
    w0 = '0;
    w0[s].k[c*4 +: 4] = d;
  end
  always_comb begin
    w1 = '0;
    w1[s].k[j][c][3:0] = d;
    w1[s].k[j][c][7:4] = d;
  end
  always_ff @(posedge clk) w2 <= {d, d, d, d, d, d, d, d, 2'b0};
  always_comb begin
    o2 = w2[s].k[j][c*4 +: 4];
    o2 = o2 ^ w2[s].k[j][3:0];
  end
  for (genvar g = 0; g < 2; g++) begin : gl
    always_comb begin
      w3[g] = '0;
      w3[g].k[j][c*4 +: 4] = d;
      w3[g].k[g][3:0] = d;
    end
  end
  always_comb begin
    w4 = '0;
    w4[s].k[j][c*4 +: 4] = w2[j].k[s][c*4 +: 4];
  end
  assign o0 = w0; assign o1 = w1; assign o3 = w3; assign o4 = w4;
endmodule
module top(input logic clk, input logic s, j, c, input logic [3:0] d, output logic [17:0] a0, output logic [65:0] a1,
           output logic [3:0] a2, output logic [33:0] a3, a4);
  dut u0(clk, s, j, c, d, a0, a1, a2, a3, a4);
endmodule
