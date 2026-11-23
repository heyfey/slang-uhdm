module dut(output int y);
  function automatic logic [11:0] f(input int v);
    logic [11:0] t = '1;
    t = t & v;
    return t;
  endfunction
  localparam P = f(3);
  assign y = 0;
endmodule
