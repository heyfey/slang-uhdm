module sub (output logic [7:0] o);
  function automatic logic [7:0] f(logic [7:0] x); return x; endfunction
  assign o = f(1 + 2);
endmodule
module top (output logic [7:0] y, z);
  sub u1 (.o(y));
  sub u2 (.o(z));
endmodule
