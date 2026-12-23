// a module variable target wider than the return
module dut (output [15:0] y);
  logic [15:0] v;
  function logic [7:0] f(input [7:0] d);
    return 8'd9;
  endfunction
  assign v = f(1);
  assign y = v;
endmodule
