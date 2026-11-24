package q;
  parameter int K = 8;
  localparam int K2 = K / 4;
endpackage
module dut(output [31:0] y);
  function integer f;
    input integer x;
    integer t;
    begin
      if (x > 2) t = 7;
      else t = 8;
      f = t;
    end
  endfunction
  localparam L = f(q::K2);
  assign y = L;
endmodule
