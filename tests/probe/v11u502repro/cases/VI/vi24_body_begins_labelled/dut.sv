// v11u502 VI: a multi-statement body whose first statement is a labelled block.
module top;
  function int f;
    int a = 1;
    begin : first
      a = a + 1;
    end
    f = a;
  endfunction
  int r;
  initial r = f();
endmodule
