module dut(output int y);
  function automatic logic [7:0] f(input int v);
    return v + 1;
  endfunction
  localparam P = f(3);
  assign y = P;
endmodule
