module sub #(parameter P = 1) (output [31:0] y);
  assign y = P;
endmodule
module dut(output [31:0] y);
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
  sub #(.P(f(R))) u(.y(y));
endmodule
