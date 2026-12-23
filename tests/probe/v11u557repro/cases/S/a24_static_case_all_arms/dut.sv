module top(output int y);
  function int f(input int a);
    int t;
    case (a)
      1: t = 10;
      default: t = 20;
    endcase
    return t;
  endfunction
  assign y = f(1);
endmodule
