module sub #(parameter A = 1, parameter B = A * 2, parameter C = B - 1) (output [31:0] y);
  function integer f;
    input integer x;
    integer t;
    begin
      if (x > 2) t = 7;
      else t = 8;
      f = t;
    end
  endfunction
  localparam L = f(C);
  assign y = L;
endmodule
module dut(output [31:0] y1, output [31:0] y2);
  sub #(.A(3)) u1(.y(y1));
  sub #(.B(2)) u2(.y(y2));
endmodule
