module top(output logic [31:0] y);
  function automatic int f(input int a, input int b = 2);
    int s = 0; for (int i = 0; i < b; i++) s = s + a; return s;
  endfunction
  assign y = f(1);
endmodule
