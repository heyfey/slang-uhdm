module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output y);
  if (1) begin : gb
    function f(input z); f = sel & z; endfunction
  end
  assign y = g;
  sub u (.S(sel));
endmodule
