module dut(output wire [31:0] out);
  function automatic int f(input int a);
    int m [2][2];
    m[1][0] = 5;
    return a + m[1][0];
  endfunction
  assign out = f(1);
endmodule
