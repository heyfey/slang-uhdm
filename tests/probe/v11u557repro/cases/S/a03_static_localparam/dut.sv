module top(output logic [7:0] y);
  function int f(input int n);
    integer k;
    f = 0;
    for (k = 0; k < n; k = k + 1) f = f + 2;
  endfunction
  localparam int P = f(3);
  assign y = P + f(2);
endmodule
