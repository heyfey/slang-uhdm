module sub #(parameter P = 1) (output [f(P*2)-1:0] y);
  function integer f;
    input integer x;
    integer t;
    begin
      if (x > 2) t = 7;
      else t = 8;
      f = t;
    end
  endfunction
  assign y = 0;
endmodule
module dut(output [6:0] y);
  sub #(.P(5)) u(.y(y));
endmodule
