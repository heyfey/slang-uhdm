module leaf #(parameter int K = 4) (input logic [3:0] a, output logic [3:0] b);
  typedef logic [3:0] m_t;
  for (genvar i = 0; i < $bits(m_t); i++) begin : g
    assign b[i] = a[i];
  end
endmodule
module dut (input logic [3:0] a, output logic [3:0] b, output logic [3:0] c);
  leaf #(.K(2)) u (.a(a), .b(b));
  leaf #(.K(3)) v (.a(a), .b(c));
endmodule
