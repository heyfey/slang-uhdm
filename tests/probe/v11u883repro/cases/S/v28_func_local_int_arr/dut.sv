module t(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] x);
    int m [2];
    m[0] = x;
    return m[0];
  endfunction
  assign y = f(a);
endmodule
