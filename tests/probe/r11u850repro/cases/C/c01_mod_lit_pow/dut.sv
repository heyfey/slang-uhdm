// § litOpArgBare850: a literal-only operation actual of a module function is bare
module dut (input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(logic [7:0] x); return x; endfunction
  assign y = f(2 ** 3);
endmodule
