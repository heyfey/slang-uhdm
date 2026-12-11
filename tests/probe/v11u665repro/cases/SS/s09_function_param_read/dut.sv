module dut #(parameter W = 8) (input logic [31:0] a, output logic [31:0] o);
  function automatic logic [31:0] f(input logic [31:0] x);
    return {<<W{x}};
  endfunction
  assign o = f(a);
endmodule
