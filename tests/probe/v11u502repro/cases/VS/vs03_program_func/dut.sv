// v11u502 VS: a paren-less program function with dynamic-array and initialised locals.
program prg;
  function int f;
    int d [];
    int n = 2;
    d = new[n];
    return d.size();
  endfunction
  int r;
  initial r = f();
endprogram
module top;
endmodule
