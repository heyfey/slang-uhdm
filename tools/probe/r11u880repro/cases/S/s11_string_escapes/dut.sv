module m;
  function int f(string s);
    return 0;
  endfunction
  int r;
  initial begin
     r = f("\x01\a\t\n\v\f\r\"\\z");
  end
endmodule
