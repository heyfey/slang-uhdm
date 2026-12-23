module dut(input logic [7:0] a, input logic [7:0] b, input logic [3:0] c, output logic [7:0] y);
  function automatic logic f(logic [7:0] p, logic [7:0] q); return p[0] ^ q[0]; endfunction
  assign y = '{7: f(a, b), default: 1'b0};
endmodule
