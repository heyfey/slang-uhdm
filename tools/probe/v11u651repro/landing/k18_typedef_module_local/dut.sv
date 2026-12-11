module top(output logic [31:0] o);
  function automatic int f(int a);
    return a + 3;
  endfunction
  typedef logic [7:0] m_t;
  typedef m_t mm_t;
  localparam mm_t P = f(1);
  localparam m_t Q = f(2);
  logic [31:0] x;
  assign x = Q;
  assign o = P;
endmodule
