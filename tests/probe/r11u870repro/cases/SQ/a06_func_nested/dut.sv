function int F();
  int x;
  x = 0;
  begin
    randsequence(main) main : { x = 1; }; endsequence
    x = x + 2;
  end
  return x;
endfunction
module top;
  int y;
  initial y = F();
endmodule
