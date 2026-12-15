module leaf #(parameter int K = 4) (input logic [3:0] a, output logic [3:0] b);
  typedef logic [K-1:0] m_t;
  for (genvar i = 0; i < $bits(m_t); i++) begin : g
    assign b[i] = a[i];
  end
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
