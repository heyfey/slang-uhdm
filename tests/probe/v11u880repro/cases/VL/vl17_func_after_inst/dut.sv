module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output y);
  assign y = g;
  sub u (.S(sel));
  function f(input z); f = sel & z; endfunction
endmodule
