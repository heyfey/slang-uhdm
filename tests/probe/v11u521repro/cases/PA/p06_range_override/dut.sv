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
  logic [f(R)-1:0] r;
  assign r = 0;
  assign y = r;
endmodule
module dut(output [31:0] y);
  sub #(.P(5)) u1(.y(y));
endmodule
