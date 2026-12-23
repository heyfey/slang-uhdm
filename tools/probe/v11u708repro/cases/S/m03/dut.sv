package q3;
  typedef logic [1:0] ut_e;
  typedef ut_e [0:2] row_t;
  typedef struct packed { row_t [0:1] U; logic [5:0] flat; } impl_t;
  localparam impl_t IMPL = '{U: {2'b01, 2'b10, 2'b11, 2'b00, 2'b01, 2'b10}, flat: 6'h2a};
endpackage
module mid #(parameter bit SEL = 1'b0) (output logic [5:0] o, output logic [5:0] m, output logic [5:0] w);
  localparam q3::row_t TOPL = q3::IMPL.U[1];
  assign m = TOPL;
  if (SEL) begin : g_a
    localparam q3::row_t L = q3::IMPL.U[0];
    assign o = L;
  end else begin : g_b
    localparam q3::row_t L = q3::IMPL.U[1];
    localparam logic [5:0] F = q3::IMPL.flat;
    assign o = L ^ F;
  end
  for (genvar i = 0; i < 2; i++) begin : g_w
    if (i == 0) begin : first
      localparam q3::row_t L = q3::IMPL.U[i];
      assign w[2:0] = {L[0][0], L[1][0], L[2][0]};
    end else begin : rest
      localparam q3::ut_e E = q3::IMPL.U[i][2];
      assign w[5:3] = {1'b0, E};
    end
  end
endmodule
module top (output logic [5:0] o0, o1, m0, m1, w0, w1);
  mid u0 (.o(o0), .m(m0), .w(w0));
  mid #(.SEL(1'b1)) u1 (.o(o1), .m(m1), .w(w1));
endmodule
