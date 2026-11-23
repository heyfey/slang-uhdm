module dut(output int y);
  function automatic int f(input int x);
    return x + 1;
  endfunction
  localparam int P = f(3);
  assign y = P;
endmodule
