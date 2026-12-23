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
  if (1) begin : g
    localparam L = f(R);
    assign y = L;
  end
endmodule
