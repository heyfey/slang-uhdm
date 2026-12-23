module dut (input logic [23:0] a, output logic [23:0] o);
  localparam int W = 6;
  function automatic logic [23:0] f(logic [23:0] x); return {<<W{x}}; endfunction
  assign o = f(a);
endmodule
