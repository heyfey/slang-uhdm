module dut(output int y);
  function automatic int f(int x);
    int t, k;
    t = 0;
    k = 0;
    while (k < x) begin k = k + 1; t = 4; end
    case (x)
      2: t = 7;
      3: t = 8;
      default: t = 9;
    endcase
    return t;
  endfunction
  assign y = f(3);
endmodule
