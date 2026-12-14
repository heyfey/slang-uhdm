module lp #(parameter bit [3:0] A = 4'd5, parameter int N = 3, parameter logic [39:0] WIDE = 40'hFF_0000_0001,
            parameter logic signed [7:0] SN = -8'sd3)
  (output logic [31:0] o [14], output logic [39:0] wo);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam sum_lp = A[0] + A[1] + A[2];
    localparam neg_lp = -N;
    localparam not_lp = ~A;
    localparam red_lp = &A;
    localparam lnot_lp = !N;
    localparam mul_lp = N * i;
    localparam shl_lp = A << 2;
    localparam eq_lp = (N == 3);
    localparam and_lp = (N > 1) && (i < 1);
    localparam tern_lp = (i == 0) ? A : N;
    localparam cat_lp = {A, A};
    localparam wide_lp = WIDE + 1;
    localparam sn_lp = SN + 1;
    localparam int typed_lp = N + i;
    localparam logic [3:0] vec_lp = A + 4'd1;
    localparam lit_lp = 7;
    if (i == 0) begin : first
      assign o[0] = sum_lp;
      assign o[1] = neg_lp;
      assign o[2] = not_lp;
      assign o[3] = red_lp;
      assign o[4] = lnot_lp;
      assign o[5] = mul_lp;
      assign o[6] = shl_lp;
      assign o[7] = eq_lp;
      assign o[8] = and_lp;
      assign o[9] = tern_lp;
      assign o[10] = cat_lp;
      assign wo = wide_lp;
      assign o[11] = sn_lp;
      assign o[12] = typed_lp + vec_lp;
      assign o[13] = lit_lp;
    end
  end
endmodule
module top (output logic [31:0] o0 [14], o1 [14], output logic [39:0] w0, w1);
  lp u0 (.o(o0), .wo(w0));
  lp #(.A(4'd9), .N(2), .WIDE(40'h1_0000_0000), .SN(8'sd100)) u1 (.o(o1), .wo(w1));
endmodule
