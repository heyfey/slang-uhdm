// loop function as a port actual
module sub (input [7:0] a, output [7:0] b);
  assign b = a;
endmodule
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    f = 8'd0;
    for (int i = 0; i < 3; i++) f = f + 8'd2;
  endfunction
  sub u (.a(f(1)), .b(y));
endmodule
