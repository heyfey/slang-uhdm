module sub();
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
endmodule
module top(output logic [31:0] y);
  sub u();
  assign y = u.f(1, 2);
endmodule
