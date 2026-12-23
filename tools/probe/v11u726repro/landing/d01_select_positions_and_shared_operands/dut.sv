package rp;
  localparam bit [1:0][2:0][2:0] TA = { {3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000} };
  localparam bit [2:0] K = 3'b110;
  localparam bit [1:0][2:0][2:0] TM = { {K, 3'b101, K}, {3{3'b001}} };
  localparam bit [1:0][3:0] T2 = { 4'h9, 4'h6 };
endpackage
module rd import rp::*; #(parameter bit [1:0][2:0][2:0] mat_p = TA, parameter bit [1:0][3:0] two_p = T2)
  (input logic [1:0] s, output logic [2:0] o [12], output logic [8:0] w, output logic b, output logic [3:0] q [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = mat_p[1][i];
  end
  assign o[3] = mat_p[1][0];
  assign o[4] = mat_p[1][0];
  assign o[5] = mat_p[0][2];
  assign o[6] = mat_p[0][s];
  assign o[7] = mat_p[s[0]][1];
  assign o[8] = mat_p[1][2] ^ mat_p[0][2];
  assign w = mat_p[1];
  assign b = mat_p[1][2][0];
  assign o[9] = {1'b0, mat_p[1][1][2:1]};
  always_comb o[10] = mat_p[0][1];
  if (mat_p[1][2] == 3'b011) begin : gi
    assign o[11] = mat_p[0][0];
  end else begin : ge
    assign o[11] = mat_p[1][1];
  end
  assign q[0] = two_p[1];
  assign q[1] = two_p[0];
  assign q[2] = {two_p[1][1:0], two_p[0][3:2]};
endmodule
module top import rp::*; (input logic [1:0] s, output logic [2:0] o0 [12], o1 [12], o2 [12], output logic [8:0] w0, w1, w2,
                          output logic b0, b1, b2, output logic [3:0] q0 [3], q1 [3], q2 [3]);
  rd r0 (.s(s), .o(o0), .w(w0), .b(b0), .q(q0));
  rd #(.mat_p(TM)) r1 (.s(s), .o(o1), .w(w1), .b(b1), .q(q1));
  rd #(.mat_p({ {3'd1, 3'd2, 3'd3}, {3'd4, 3'd5, 3'd6} }), .two_p({4'h3, 4'hC})) r2 (.s(s), .o(o2), .w(w2), .b(b2), .q(q2));
endmodule
