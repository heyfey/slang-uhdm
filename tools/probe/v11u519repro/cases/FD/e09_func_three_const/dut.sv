module dut(output logic [7:0] y);
  function automatic int f(input int n);
    int s = 0;
    for (int i = 0, j = n, k = 1; i < n; i++, j--)
      s = s + i * k + j;
    return s;
  endfunction
  localparam int P = f(4);
  assign y = P;
endmodule
