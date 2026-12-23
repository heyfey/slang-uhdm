module top(input logic [1:0] a, input logic b, output logic [7:0] o);
  typedef logic [7:0] m_t [3][2];
  function automatic logic [7:0] f(input logic [1:0] x, input logic y);
    m_t m;
    for (int i = 0; i < 3; i++)
      for (int j = 0; j < 2; j++)
        m[i][j] = 8'(i * 2 + j);
    return m[x][y];
  endfunction
  assign o = f(a, b);
endmodule
