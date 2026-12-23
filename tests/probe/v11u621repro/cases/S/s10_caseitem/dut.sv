module top(input integer a, output logic y);
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  always_comb case (a) f(3): y = 1; default: y = 0; endcase
endmodule
