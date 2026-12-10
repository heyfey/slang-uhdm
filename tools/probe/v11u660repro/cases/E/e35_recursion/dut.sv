module top(output logic [31:0] y);
  function automatic int f(input int n);
    return (n <= 1) ? 1 : n * f(n - 1);
  endfunction
  assign y = f(4);
endmodule
