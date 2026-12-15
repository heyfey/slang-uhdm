module leaf (input logic [3:0] a, output logic [3:0] b);
  typedef logic [3:0] m_t;
  if (1) begin : o
    if ($bits(m_t) == 4) begin : g
      assign b = a;
    end
  end
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
