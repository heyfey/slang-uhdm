module sub(output logic [31:0] y);
  function automatic int f(input int a, input int b = 'h2);
    return a + b;
  endfunction
  assign y = f(1);
endmodule
module top(output logic [31:0] y, z);
  sub u1(.y(y));
  sub u2(.y(z));
endmodule
