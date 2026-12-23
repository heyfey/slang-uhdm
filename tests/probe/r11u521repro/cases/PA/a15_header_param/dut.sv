module dut #(parameter A = 16, parameter B = 4, parameter R = A / B) (output [31:0] y);
  function integer f;
    input integer x;
    integer t;
    begin
      if (x > 2) t = 7;
      else t = 8;
      f = t;
    end
  endfunction
  localparam L = f(R);
  assign y = L;
endmodule
