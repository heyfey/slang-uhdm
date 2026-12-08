module top();
  function integer f(input integer x);
    reg [31:0] a [1:-1]; integer i; for (i = -1; i <= 1; i = i + 1) a[i] = i + 7; f = a[x - 4];
  endfunction
  localparam P = f(3);
endmodule
