module top(output [31:0] y);
  function integer f(input integer idx);
    reg [31:0] a[1:-1];
    integer i;
    begin
      for (i = -1; i <= 1; i = i + 1) a[i] = i;
      f = a[idx];
    end
  endfunction
  localparam P = f({1'b1, 1'b0});
  assign y = P;
endmodule
