module top(output int o);
  function automatic int f(int n);
    case (n)
      0: return 4;
      1: return 7;
    endcase
    return 5;
  endfunction
  assign o = f(3);
endmodule
