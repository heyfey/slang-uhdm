module sub #(parameter integer Q = 3) (output logic [7:0] o);
  assign o = Q;
endmodule
module top(input logic pin = 007);
  parameter integer P = 00;
  parameter integer R = 007;
  typedef enum logic [3:0] {M0 = 007, M1} e_t;
  logic [7:0] o1, o2, o3;
  logic [R : P] v1;
  logic [7:0] v2 = 007;
  integer x = 007;
  assign o1 = P + R;
  sub #(.Q(R)) u1(o1);
  sub #(.Q(00)) u2(o2);
  sub #(007) u3(o3);
  if (P == 0) begin : g1
    logic a;
  end
  for (genvar i = 0; i < 007; i++) begin : gl
    logic b;
  end
endmodule
