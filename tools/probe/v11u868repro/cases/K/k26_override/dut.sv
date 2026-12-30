module c #(parameter P = 0) (output [31:0] y);
  assign y = P;
endmodule
module top(output [31:0] y);
  function integer f(input integer idx);
    reg [31:0] a[1:-1];
    integer i;
    begin
      for (i = -1; i <= 1; i = i + 1) a[i] = i;
      f = a[idx];
    end
  endfunction
  c #(.P(f(-2))) u(y);
endmodule
