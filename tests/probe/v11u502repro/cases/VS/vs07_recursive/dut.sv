// v11u502 VS: a recursive automatic non-ANSI function with an initialised local.
module top;
  function automatic int fact;
    input int n;
    int r = 1;
    begin
      if (n > 1) r = n * fact(n - 1);
      fact = r;
    end
  endfunction
  int r;
  initial r = fact(4);
endmodule
