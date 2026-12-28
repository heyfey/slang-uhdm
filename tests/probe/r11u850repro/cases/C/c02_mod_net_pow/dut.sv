// § litOpArgBare850 pair of c01: a net leaf keeps the formal's typespec
module dut (input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(logic [7:0] x); return x; endfunction
  assign y = f(a ** 3);
endmodule
