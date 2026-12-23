program prg (input logic [3:0] i, output logic [3:0] o);
  function automatic logic [3:0] inv(logic [3:0] a); return ~a; endfunction
  assign o = inv(i);
  initial begin end
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
