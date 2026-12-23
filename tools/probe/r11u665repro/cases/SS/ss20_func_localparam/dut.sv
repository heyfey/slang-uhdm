module dut (input logic [23:0] a, output logic [23:0] o);
  function automatic logic [23:0] f(logic [23:0] x);
    localparam int W = 6;
    return {<<W{x}};
  endfunction
  assign o = f(a);
endmodule
