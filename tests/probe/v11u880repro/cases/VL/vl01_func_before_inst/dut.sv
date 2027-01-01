module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output y);
  function f(input z); f = sel & z; endfunction
  assign y = g;
  sub u (.S(sel));
endmodule
