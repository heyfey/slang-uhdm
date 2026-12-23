// v11u502 VI: a const initialised local in a paren-less function.
module top;
  function int f;
    const int c = 9;
    begin
      f = c;
    end
  endfunction
  int r;
  initial r = f();
endmodule
