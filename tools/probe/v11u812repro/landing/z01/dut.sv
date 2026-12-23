module tbl #(parameter bit [1:0][3:0] m_p = 8'b1010_0110, parameter logic [2:0] k_p = 3'b101)
  (output logic [3:0] a, output logic [1:0] b, output logic c);
  for (genvar i = 0; i < 4; i++) begin : g
    localparam s_lp = m_p[1][i] + m_p[0][i];
    localparam t_lp = m_p[0][i] + m_p[0][3-i] + k_p[0];
    assign a[i] = s_lp ^ t_lp;
  end
  if (k_p[2]) begin : h
    localparam u_lp = k_p[1:0] + m_p[1][1:0];
    localparam v_lp = k_p[2:1] - m_p[0][3:2];
    assign b = u_lp + v_lp;
  end else begin : h
    localparam u_lp = k_p[1:0] * m_p[1][3:2];
    assign b = u_lp;
  end
  localparam w_lp = m_p[1][3] + m_p[0][0];
  assign c = w_lp;
endmodule
module y01(output logic [3:0] a0, a1, a2, output logic [1:0] b0, b1, b2, output logic c0, c1, c2);
  tbl t0 (a0, b0, c0);
  tbl #(.m_p(8'b1111_0001)) t1 (a1, b1, c1);
  tbl #(.m_p(8'b0000_1111), .k_p(3'b011)) t2 (a2, b2, c2);
endmodule
