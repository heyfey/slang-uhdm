// § litOpArgBare850: logical, reduction and modulo operators over literals
module dut (input logic [7:0] a, output logic [7:0] y, output logic [7:0] z, output logic [7:0] w);
  function automatic logic [7:0] f(logic [7:0] x); return x; endfunction
  assign y = f(2 && 3);
  assign z = f(&3);
  assign w = f(7 % 3);
endmodule
