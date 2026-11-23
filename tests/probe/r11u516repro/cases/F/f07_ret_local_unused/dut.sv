module dut(output int y);
  function automatic integer f(input integer v);
    int acc;
    acc = v + 1;
    return acc;
  endfunction
  localparam P = f(2);
  assign y = 0;
endmodule
