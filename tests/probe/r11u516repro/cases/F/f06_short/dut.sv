module dut(output int y);
  function automatic shortint f(input integer v);
    shortint t;
    t = v;
    return t;
  endfunction
  localparam P = f(5);
  assign y = P;
endmodule
