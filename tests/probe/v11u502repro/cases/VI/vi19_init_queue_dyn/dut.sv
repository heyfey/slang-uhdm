// v11u502 VI: initialised queue and dynamic-array locals in a non-ANSI function.
module top;
  function int f;
    input int x;
    int q [$] = {1, 2};
    int d [] = '{3, 4, 5};
    begin
      q.push_back(x);
      f = q.size() + d.size();
    end
  endfunction
  int r;
  initial r = f(1);
endmodule
