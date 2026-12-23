module top(input int i, output logic [31:0] y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  assign y[15:0] = g(i);
  assign y[31:16] = '0;
endmodule
