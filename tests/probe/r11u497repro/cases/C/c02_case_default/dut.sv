module dut(output int y);
  function automatic int f(int x);
    int t;
    t = 0;
    case (x)
      1: t = 2;
      default: t = 9;
    endcase
    return t;
  endfunction
  assign y = f(3);
endmodule
