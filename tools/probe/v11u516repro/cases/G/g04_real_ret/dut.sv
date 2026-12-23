module dut(output int y);
  function automatic real f(input int v);
    return 1.5;
  endfunction
  localparam P = f(3);
  assign y = 0;
endmodule
