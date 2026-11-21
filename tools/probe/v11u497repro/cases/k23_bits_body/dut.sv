module dut(output int y);
  function automatic int f(logic [7:0] x);
    int t, u;
    t = $bits(x);
    u = 3;
    return t + u;
  endfunction
  assign y = f(8'd1);
endmodule
