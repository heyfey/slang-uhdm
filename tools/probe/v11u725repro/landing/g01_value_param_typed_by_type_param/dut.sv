package pk;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } s_t;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  typedef logic [7:0] v_t;
endpackage
typedef struct packed { logic [1:0] a; logic [5:0] b; } unit_t;
module tq #(
  parameter type T = pk::s_t,
  parameter type U = logic [7:0],
  parameter type E = pk::e_t,
  parameter type N = unit_t,
  parameter T X = 8'h5A,
  parameter T X2 = 8'hC3,
  parameter U Y = 8'd9,
  parameter E K = pk::E1,
  parameter N Z = 8'h81,
  parameter T A [2] = '{8'h11, 8'h22}
) (input T in_t, output T o_t, output logic [7:0] o [8]);
  localparam T LX = 8'h0F;
  T v;
  assign v = in_t;
  assign o_t = v;
  assign o[0] = X;
  assign o[1] = X2 ^ Y;
  assign o[2] = {6'd0, K};
  assign o[3] = Z;
  assign o[4] = A[0];
  assign o[5] = A[1];
  assign o[6] = LX;
  if (X == 8'h5A) begin : g
    localparam T GX = 8'h33;
    assign o[7] = GX;
  end else begin : ge
    assign o[7] = X.lo;
  end
endmodule
module other #(parameter type T = pk::v_t, parameter T X = 8'd1) (output logic [7:0] o);
  assign o = X;
endmodule
module top (input pk::s_t i, output pk::s_t t0, t1, t2, output logic [7:0] o0 [8], o1 [8], o2 [8], output logic [7:0] p0, p1);
  tq a (.in_t(i), .o_t(t0), .o(o0));
  tq #(.X(8'hFF), .Y(8'd1)) b (.in_t(i), .o_t(t1), .o(o1));
  tq c (.in_t(i), .o_t(t2), .o(o2));
  other d (.o(p0));
  other e (.o(p1));
endmodule
