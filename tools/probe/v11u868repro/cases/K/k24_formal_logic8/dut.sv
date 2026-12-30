module top(output [31:0] y);
  function integer f(input logic [7:0] idx);
    reg [31:0] a[1:0];
    integer i;
    begin
      for (i = 0; i <= 1; i = i + 1) a[i] = i;
      f = a[idx];
    end
  endfunction
  localparam P = f(1+1);
  assign y = P;
endmodule
