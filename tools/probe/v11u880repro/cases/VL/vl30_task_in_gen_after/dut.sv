module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output y);
  assign y = g & sel;
  sub u (.S(sel));
  if (1) begin : gb
    function f(input z); f = z & sel; endfunction
  end
endmodule
