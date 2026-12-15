module leaf (input logic [3:0] a, output logic [3:0] b);
  typedef logic [3:0] m_t;
  typedef m_t n_t;
  if ($bits(n_t) == 4) begin : g
    assign b = a;
  end
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
