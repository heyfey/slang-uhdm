module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output y);
  function f1(input z); f1 = z; endfunction
  assign y = g;
  sub u (.S(sel));
  function f2(input z); f2 = sel & z; endfunction
  function f3(input z); f3 = z | sel; endfunction
endmodule
