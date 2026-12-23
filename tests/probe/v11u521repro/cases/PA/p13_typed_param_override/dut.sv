module sub #(parameter int unsigned P = 1) (output [31:0] y);
  function integer f;
    input integer x;
    integer t;
    begin
      if (x > 2) t = 7;
      else t = 8;
      f = t;
    end
  endfunction
  localparam int unsigned R = P * 2;
  localparam int L = f(R);
  assign y = L;
endmodule
module dut(output [31:0] y);
  sub #(.P(5)) u(.y(y));
endmodule
