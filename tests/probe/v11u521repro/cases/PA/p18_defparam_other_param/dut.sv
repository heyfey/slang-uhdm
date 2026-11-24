module sub #(parameter P = 5, parameter Q = 0) (output [31:0] y);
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
  assign y = L + Q;
endmodule
module dut(output [31:0] y);
  sub u(.y(y));
  defparam u.Q = 1;
endmodule
