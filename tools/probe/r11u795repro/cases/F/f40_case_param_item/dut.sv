module top(output int o);
  parameter int P = 1;
  function automatic int f(int n);
    case (n)
      0: return 4;
      P: return 7;
    endcase
    return 5;
  endfunction
  assign o = f(1);
endmodule
