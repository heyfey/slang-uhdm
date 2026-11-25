// unvalued (net) actual, never read: the srlgUnvaluedActualLitRetFold8 replay
module dut (input [7:0] x, output [31:0] y);
  function logic [7:0] f(input [7:0] d);
    return 8'd42;
  endfunction
  assign y = f(x);
endmodule
