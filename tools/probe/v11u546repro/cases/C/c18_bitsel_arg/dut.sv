module dut(input wire [2:0] sel, input wire [3:0] e, output wire o);
  function automatic [2:0] f1(input x); f1 = {2'b0, x}; endfunction
  assign o = e >= f1(sel[2]);
endmodule
