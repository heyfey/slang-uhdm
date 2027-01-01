module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output y);
  sub u (.S(sel));
  assign y = g & sel;
  function f(input z); f = z & sel; endfunction
endmodule
