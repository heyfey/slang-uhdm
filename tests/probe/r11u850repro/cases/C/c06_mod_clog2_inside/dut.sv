// § litOpArgBare850: `$clog2` of a literal inside the operation
module dut (input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(logic [7:0] x); return x; endfunction
  assign y = f($clog2(8) + 1);
endmodule
