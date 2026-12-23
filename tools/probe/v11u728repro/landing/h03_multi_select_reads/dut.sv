package pd;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  typedef struct packed { logic [3:0][7:0] Tab; bit [15:0] RO; logic signed [7:0] sg; e_t e; logic [11:0] d; } cfg_t;
  localparam cfg_t C = '{Tab: {8'hA5, 8'h3C, 8'hF0, 8'h0F}, RO: 16'b0000_0000_1010_0101, sg: -8'sd3, e: E2, d: 12'd2748};
endpackage
module ms #(parameter pd::cfg_t K = pd::C, parameter pd::cfg_t L = pd::C)
  (input logic [3:0] s, input logic [1:0] r, output logic [7:0] o [12], output logic w1, output logic [3:0] w4, output logic [63:0] w64);
  assign w1 = K.Tab[2][5];
  assign o[0] = {7'd0, K.Tab[1][7]};
  assign o[1] = K.Tab[2];
  assign o[2] = {K.RO[7], K.RO[5], K.RO[2], K.RO[0], 4'd0};
  assign o[3] = K.Tab[3] ^ K.Tab[0];
  assign w4 = K.Tab[1][7:4];
  assign o[4] = {7'd0, K.Tab[r][s[2:0]]};
  assign o[5] = {K.RO[s], K.Tab[0][0], 6'd0};
  assign o[6] = {K.RO[1], L.RO[0], 6'd0};
  assign o[7] = {4'd0, K.sg[7:4]} + {4'd0, K.sg[3:0]};
  assign o[8] = {K.d[11:8], K.d[3:0]};
  assign w64 = {K.Tab[3][0], K.Tab[0][0]};
  assign o[9] = {4'd0, K.Tab[0][3:0]} + {4'd0, K.Tab[0][7:4]};
  assign o[10] = {6'd0, K.e[1], K.e[0]};
  assign o[11] = K.Tab[2][5] ? 8'd1 : 8'd2;
endmodule
module top (input logic [3:0] s, input logic [1:0] r, output logic [7:0] x [12], y [12], z [12], output logic [2:0] w1, output logic [3:0] w4 [3], output logic [63:0] w64 [3]);
  ms a (.s(s), .r(r), .o(x), .w1(w1[0]), .w4(w4[0]), .w64(w64[0]));
  ms #(.K('{Tab: 32'h01020304, RO: 16'hFFFF, sg: 8'sd5, e: pd::E1, d: 12'd7})) b (.s(s), .r(r), .o(y), .w1(w1[1]), .w4(w4[1]), .w64(w64[1]));
  ms c (.s(s), .r(r), .o(z), .w1(w1[2]), .w4(w4[2]), .w64(w64[2]));
endmodule
