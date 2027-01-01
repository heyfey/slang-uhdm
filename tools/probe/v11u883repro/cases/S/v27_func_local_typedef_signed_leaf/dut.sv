module t(input logic [7:0] a, output logic [7:0] y);
  typedef logic signed [7:0] s_t;
  function automatic logic [7:0] f(input logic [7:0] x);
    s_t m [2];
    m[0] = x;
    return m[0];
  endfunction
  assign y = f(a);
endmodule
