// § litOpArgBare850 abstention (residue): a cast at the top of the actual keeps its own typespec
module dut (input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(logic [7:0] x); return x; endfunction
  assign y = f(8'(3));
endmodule
