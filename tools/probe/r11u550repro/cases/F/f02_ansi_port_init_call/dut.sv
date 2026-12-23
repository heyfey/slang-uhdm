// r11u550 F/f02: an ANSI output variable port initialized by a call.
module dut(output int w = sq(3));
  function automatic int sq(int a);
    return a * a;
  endfunction
endmodule
