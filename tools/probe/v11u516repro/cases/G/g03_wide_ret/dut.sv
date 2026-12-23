module dut(output int y);
  function automatic logic [99:0] f(input int v);
    return 100'd5;
  endfunction
  localparam P = f(3);
  assign y = 0;
endmodule
