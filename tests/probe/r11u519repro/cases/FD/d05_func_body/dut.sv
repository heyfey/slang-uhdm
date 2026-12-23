module dut(input logic [7:0] a, output logic [7:0] rev);
  function automatic logic [7:0] f(input logic [7:0] x);
    for (int i = 0, j = 7; i < 8; i++, j--)
      f[j] = x[i];
  endfunction
  assign rev = f(a);
endmodule
