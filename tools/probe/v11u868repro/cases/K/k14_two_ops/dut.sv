module top(output [31:0] y);
  function integer g(input integer k, input integer idx);
    reg [31:0] a[1:-1];
    integer i;
    begin
      for (i = -1; i <= 1; i = i + 1) a[i] = i;
      g = a[idx] + k;
    end
  endfunction
  localparam P = g(1+1, -2);
  assign y = P;
endmodule
