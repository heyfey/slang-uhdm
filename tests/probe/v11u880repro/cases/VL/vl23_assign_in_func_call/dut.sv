module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output y);
  function f(input z); f = z; endfunction
  assign y = f(sel);
  sub u (.S(sel));
endmodule
