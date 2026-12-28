// § litOpArgBare850: the second actual beside a net
module dut (input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] g(logic [7:0] x, logic [7:0] w); return x ^ w; endfunction
  assign y = g(a, 2 - 1);
endmodule
