package p;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  function automatic int c (int x);
    case (x) 1: return f(x); default: return 0; endcase
  endfunction
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule
