program prg;
  int vals [4];
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  int r;
  initial r = f();
endprogram
module top;
  prg p ();
endmodule
