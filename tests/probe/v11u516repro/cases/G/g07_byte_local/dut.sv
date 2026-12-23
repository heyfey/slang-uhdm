module dut(output int y);
  function automatic int f(input int v);
    byte t;
    t = v + 1;
    return t;
  endfunction
  localparam P = f(3);
  assign y = 0;
endmodule
