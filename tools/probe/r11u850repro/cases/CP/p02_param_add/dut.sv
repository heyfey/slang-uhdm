// § litOpArgBare850 abstention: a parameter leaf under an addition; golden keeps the formal's typespec
module dut #(parameter int P = 3) (input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(logic [7:0] x); return x; endfunction
  assign y = f(P + 1);
endmodule
