// § litOpArgBare850 pair of c01: in a function body the same actual keeps the formal's typespec
module dut (input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(logic [7:0] x); return x; endfunction
  function automatic logic [7:0] h(logic [7:0] z); return f(2 ** 3) ^ z; endfunction
  assign y = h(a);
endmodule
