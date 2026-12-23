// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [31:0] out);
  function automatic logic [31:0] f(input logic [31:0] x); return x; endfunction
  assign out = f($unsigned({8'ha4}));
endmodule
