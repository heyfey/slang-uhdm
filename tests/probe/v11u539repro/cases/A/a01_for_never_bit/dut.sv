// for loop that never runs, bit-vector return: the stored literal stands
module dut (output [7:0] y);
  function bit [7:0] f(input [7:0] d);
    f = 8'd5;
    for (int i = 0; i < 0; i++) f = 8'd9;
  endfunction
  assign y = f(1);
endmodule
