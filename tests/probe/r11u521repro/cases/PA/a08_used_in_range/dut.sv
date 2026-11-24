module dut(input clk, output [31:0] y);
  parameter A = 16;
  parameter B = 4;
  function integer f;
    input integer x;
    integer t;
    begin
      if (x > 2) t = 7;
      else t = 8;
      f = t;
    end
  endfunction
  localparam R = A / B;
  localparam L = f(R);
  reg [L-1:0] r;
  assign y = r;
endmodule
