package pk;
  typedef enum logic [1:0] { M0, M1, M2 } m_e;
  typedef struct packed { logic [3:0] n; } in_t;
  typedef struct packed { logic [7:0] instr; logic [7:0] mask; m_e mode; in_t inner; logic signed [3:0] sg; } row_t;
endpackage
module rd #(
  parameter pk::row_t TBL [3] = '{'{instr: 8'h11, mask: 8'h0F, mode: pk::M1, inner: '{n: 4'd3}, sg: 4'sd2},
                                    '{instr: 8'h22, mask: 8'hF0, mode: pk::M2, inner: '{n: 4'd5}, sg: -4'sd3},
                                    '{instr: 8'h33, mask: 8'h3C, mode: pk::M0, inner: '{n: 4'd7}, sg: 4'sd0}},
  parameter pk::row_t [1:0] PKD = '{'{instr: 8'h44, mask: 8'h55, mode: pk::M1, inner: '{n: 4'd1}, sg: 4'sd1},
                                     '{instr: 8'h66, mask: 8'h77, mode: pk::M0, inner: '{n: 4'd2}, sg: 4'sd1}},
  parameter pk::row_t ONE = '{instr: 8'h88, mask: 8'h99, mode: pk::M2, inner: '{n: 4'd9}, sg: 4'sd4}
) (input logic [1:0] s, output logic [7:0] o [12], output logic [15:0] w, output logic [3:0] nar, output logic [1:0] md, output logic [3:0] sg [2]);
  assign o[0] = TBL[0].mask;
  assign o[1] = TBL[0].mask;
  assign o[2] = TBL[2].instr;
  assign o[3] = TBL[s].instr;
  assign o[4] = TBL[1].mask & TBL[1].instr;
  assign o[5] = PKD[1].mask;
  assign o[6] = ONE.mask;
  assign o[7] = {4'd0, TBL[1].inner.n};
  assign o[8] = TBL[1].inner;
  assign w = TBL[1].instr;
  assign nar = TBL[2].mask;
  assign md = TBL[1].mode;
  assign sg[0] = TBL[0].sg;
  assign sg[1] = TBL[1].sg;
  always_comb o[9] = TBL[2].mask;
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[10+i] = TBL[i].instr;
  end
endmodule
module top (input logic [1:0] s, output logic [7:0] o0 [12], o1 [12], o2 [12], output logic [15:0] w0, w1, w2,
            output logic [3:0] n0, n1, n2, output logic [1:0] m0, m1, m2, output logic [3:0] g0 [2], g1 [2], g2 [2]);
  rd a (.s(s), .o(o0), .w(w0), .nar(n0), .md(m0), .sg(g0));
  rd #(.ONE('{instr: 8'h01, mask: 8'h02, mode: pk::M0, inner: '{n: 4'd0}, sg: 4'sd0})) b (.s(s), .o(o1), .w(w1), .nar(n1), .md(m1), .sg(g1));
  rd c (.s(s), .o(o2), .w(w2), .nar(n2), .md(m2), .sg(g2));
endmodule
