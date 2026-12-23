module sub #(parameter P = 1) (output [31:0] y);
  function integer f;
    input integer x;
    integer t;
    begin
      if (x > 2) t = 7;
      else t = 8;
      f = t;
    end
  endfunction
  localparam R = P * 2;
  if (f(R) == 7) begin : g
    assign y = 1;
  end else begin : h
    assign y = 2;
  end
endmodule
module dut(output [31:0] y);
  sub #(.P(5)) u(.y(y));
endmodule
