// v11u502 VI: a function whose single statement is a labelled begin block.
module top;
  function int f;
    input int x;
    int a = 7;
    begin : body
      f = a + x;
    end
  endfunction
  int r;
  initial r = f(1);
endmodule
