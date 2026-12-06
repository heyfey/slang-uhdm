program prg (input logic [3:0] i, output logic [3:0] o);
  function automatic logic [3:0] f(input logic [3:0] a); return ~a; endfunction
  assign o = f(i);
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
