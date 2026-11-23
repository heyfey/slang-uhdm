module dut(output int y);
  function automatic integer f(input integer v);
    return v + 1;
  endfunction
  localparam P = f(2);
  assign y = 0;
endmodule
