module top(output logic [31:0] y);
  function automatic int f(input int a, input int b = 2);
    int t; if (a > 0) t = b; else t = a; return t;
  endfunction
  assign y = f(1);
endmodule
