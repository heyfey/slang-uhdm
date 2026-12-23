module dut(output int y);
  function automatic logic [3:0] f(input int x);
    f = x + 1;
  endfunction
  localparam int P = f(3);
  assign y = P;
endmodule
