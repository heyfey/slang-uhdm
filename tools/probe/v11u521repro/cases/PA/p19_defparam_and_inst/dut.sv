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
  localparam L = f(R);
  assign y = L;
endmodule
module dut(output [31:0] y1, output [31:0] y2);
  sub u1(.y(y1));
  sub #(.P(5)) u2(.y(y2));
  defparam u1.P = 4;
endmodule
