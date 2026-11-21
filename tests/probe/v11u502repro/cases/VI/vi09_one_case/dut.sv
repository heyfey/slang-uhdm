// v11u502 VI: a single-statement body: case.
module top;
  function int f;
    input int x;
    int k = 2;
    case (x)
      0: f = k;
      default: f = 1;
    endcase
  endfunction
  int r;
  initial r = f(0);
endmodule
