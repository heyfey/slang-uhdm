// return variable re-assigned from itself, bit return
module dut (output [7:0] y);
  function bit [7:0] f(input [7:0] d);
    f = 8'd1;
    f = f + 8'd1;
  endfunction
  assign y = f(1);
endmodule
