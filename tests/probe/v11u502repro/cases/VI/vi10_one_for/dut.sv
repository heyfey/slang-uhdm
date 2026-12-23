// v11u502 VI: a single-statement body: for loop accumulating into the initialised local.
module top;
  function int f;
    int acc = 0;
    for (int i = 0; i < 4; i++) acc += i;
  endfunction
  int r;
  initial r = f();
endmodule
