module dut(output int y);
  function automatic bit [3:0] f(input int v);
    return v + 1;
  endfunction
  localparam P = f(3);
  assign y = 0;
endmodule
