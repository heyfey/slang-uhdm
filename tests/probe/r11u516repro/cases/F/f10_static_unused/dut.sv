module dut(output int y);
  function static integer f(input integer v);
    static int acc = 1;
    acc = acc + v;
    return acc;
  endfunction
  localparam P = f(2);
  localparam Q = f(3);
  assign y = 0;
endmodule
