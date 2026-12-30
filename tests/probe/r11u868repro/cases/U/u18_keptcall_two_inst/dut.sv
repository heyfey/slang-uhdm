// § keptCallOpArgReduces868
module c(output [31:0] y);
  function integer f(input integer idx);
    reg [31:0] a[1:-1];
    integer i;
    begin
      for (i = -1; i <= 1; i = i + 1) a[i] = i;
      f = a[idx];
    end
  endfunction
  localparam P = f(-2);
  assign y = P;
endmodule
module top(output [31:0] y1, y2);
  c u1(y1);
  c u2(y2);
endmodule
