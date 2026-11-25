// loop refines a local, then the return variable copies it
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    logic [7:0] t;
    t = 8'd2;
    for (int i = 0; i < 2; i++) t = t << 1;
    f = t;
  endfunction
  assign y = f(1);
endmodule
