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
  if (f(R) > 7) begin : g
    assign y = 1;
  end else begin : h
    assign y = 2;
  end
endmodule
