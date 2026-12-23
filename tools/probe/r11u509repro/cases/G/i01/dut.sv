module dut #(parameter n_p, parameter m_p) (input [m_p-1:0] a, output [m_p-1:0] o);
  logic [n_p:0][m_p:0] r;
  genvar i;
  for (i = 0; i < n_p; i++)
    begin: stage
      if (i != n_p-1)
        begin
          assign r[i+1][0] = a[i];
        end
      else
        assign r[i+1][m_p-1:0] = a;
    end
  assign o = r[n_p][m_p-1:0];
endmodule
module top; endmodule
