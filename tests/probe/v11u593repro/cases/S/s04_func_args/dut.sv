program prg (input logic [3:0] i, output logic [3:0] o);
  function automatic logic [3:0] f(input logic [3:0] a, input logic [3:0] b, input int c);
    return (a ^ b) + c[3:0];
  endfunction
  assign o = f(i, i[2:0], 3);
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
