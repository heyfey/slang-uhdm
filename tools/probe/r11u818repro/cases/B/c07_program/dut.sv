program prg;
  int vals[4];
  function automatic int f;
    int vals[$];
    int n;
    foreach (vals[i]) n += vals[i];
    return n;
  endfunction
  int r;
  initial r = f();
endprogram
module top;
  prg u();
endmodule
