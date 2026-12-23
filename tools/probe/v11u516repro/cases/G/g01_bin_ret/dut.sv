module dut(output int y);
  function automatic logic [7:0] f(input int v);
    return 8'b0000_0101;
  endfunction
  localparam P = f(3);
  assign y = 0;
endmodule
