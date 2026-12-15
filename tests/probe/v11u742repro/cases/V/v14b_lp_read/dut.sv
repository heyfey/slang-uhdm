module leaf (input logic [3:0] a, output logic [3:0] b);
  localparam int L = 4;
  typedef logic [L-1:0] m_t;
  for (genvar i = 0; i < $bits(m_t); i++) begin : g
    assign b[i] = a[i];
  end
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
