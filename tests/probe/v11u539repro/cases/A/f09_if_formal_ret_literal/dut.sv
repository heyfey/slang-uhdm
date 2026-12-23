// if on the formal stores the return variable; formal makes the arm not taken
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    f = 8'd3;
    if (d > 8'd5) f = 8'd8;
  endfunction
  assign y = f(1);
endmodule
