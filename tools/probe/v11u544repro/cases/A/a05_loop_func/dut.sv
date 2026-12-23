module dut (output logic [3:0][7:0] w);
  function automatic int f(int a);
    int r = 0;
    for (int i = 0; i < a; i++) r += i;
    return r;
  endfunction
  assign w = '{f(3), 8'd1, 8'd2, 8'd3};
endmodule
