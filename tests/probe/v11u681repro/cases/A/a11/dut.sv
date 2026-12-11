module top(output logic [15:0] o);
  localparam int W [2] = '{3, 6};
  function automatic int F(input int a [2]);
    F = 1;
    if (a[1] > 5) F = 8;
  endfunction
  logic [F(W)-1:0] x;
  assign x = '1;
  assign o = 16'(x);
endmodule
