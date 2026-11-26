module dut(input wire [2:0] sel, input wire [3:0] e, output wire o);
  function automatic [2:0] f(input [2:0] x); f = x + 3'd1; endfunction
  localparam [2:0] P = 3'd2;
  assign o = e >= f(P);
endmodule
