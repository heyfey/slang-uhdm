module dut(output int y);
  function automatic int f(int x);
    int t;
    unique case (x)
      1: t = 4;
      2: t = 5;
    endcase
    priority if (x > 1) t = t + 1;
    return t;
  endfunction
  assign y = f(2);
endmodule
