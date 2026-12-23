package pk;
  typedef logic [2:0] idx_t;
endpackage
module gc #(parameter int W = 3) (input logic [3:0] hv, input logic [11:0] acts,
  output logic [5:0] o1 [4], output logic [70:0] o2 [3], output logic [8:0] o3 [3][2], output logic [9:0] o4 [3], output logic [5:0] o5 [2]);
  typedef struct packed { logic h; logic [1:0] i; logic [2:0] a; } pick_t;
  typedef struct packed { logic [0:0] b1; logic [7:0] b8; logic [31:0] b32; logic [29:0] pad; } wide_t;
  typedef struct packed { pick_t in; logic [2:0] t; } nest_t;
  typedef struct packed { logic signed [3:0] s; logic [2:0] t; pk::idx_t u; } mix_t;
  pick_t pick [4];
  wide_t wide [3];
  nest_t nest [3][2];
  mix_t mix [3];
  pick_t pos [2];
  for (genvar k = 0; k < 4; k++) begin : g_leaf
    assign pick[k] = '{h: hv[k], i: 2'(k), a: 3'(k + 1)};
    assign o1[k] = pick[k];
  end
  for (genvar k = 0; k < 3; k++) begin : g_wide
    assign wide[k] = '{b1: 1'(k), b8: 8'(k * 100), b32: 32'(k - 1), pad: 30'(k)};
    assign o2[k] = wide[k];
  end
  for (genvar i = 0; i < 3; i++) begin : g_o
    for (genvar j = 0; j < 2; j++) begin : g_i
      localparam int LP = i * 2 + j;
      assign nest[i][j] = '{in: '{h: hv[i], i: 2'(i + j), a: 3'(LP)}, t: W'(j)};
      assign o3[i][j] = nest[i][j];
    end
    if (i != 1) begin : g_if
      assign mix[i] = '{s: signed'(4'(i)), t: 3'(i), u: pk::idx_t'(i)};
    end else begin : g_else
      assign mix[i] = '{s: 4'sd0, t: W'(i), u: 3'(i)};
    end
    assign o4[i] = mix[i];
  end
  for (genvar k = 0; k < 2; k++) begin : g_pos
    assign pos[k] = '{hv[k], 2'(k), 3'(k)};
    assign o5[k] = pos[k] ^ {3'b0, 3'(k)};
  end
endmodule
module top (input logic [3:0] hv, input logic [11:0] acts,
  output logic [5:0] a1 [4], b1 [4], output logic [70:0] a2 [3], b2 [3], output logic [8:0] a3 [3][2], b3 [3][2],
  output logic [9:0] a4 [3], b4 [3], output logic [5:0] a5 [2], b5 [2]);
  gc u0 (.hv(hv), .acts(acts), .o1(a1), .o2(a2), .o3(a3), .o4(a4), .o5(a5));
  gc #(.W(3)) u1 (.hv(hv), .acts(acts), .o1(b1), .o2(b2), .o3(b3), .o4(b4), .o5(b5));
endmodule
