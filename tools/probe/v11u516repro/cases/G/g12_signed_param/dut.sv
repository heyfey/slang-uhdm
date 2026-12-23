module dut(output int y);
  function automatic logic [7:0] f(input int v);
    return v + 1;
  endfunction
  localparam signed P = f(3);
  assign y = 0;
endmodule
