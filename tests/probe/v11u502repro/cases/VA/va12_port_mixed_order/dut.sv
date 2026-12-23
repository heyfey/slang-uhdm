// v11u502 VA: locals interleaved with body ports (input, local array, input, local queue, output-less function).
module top;
  function int f;
    input int x;
    int arr [2];
    input int y;
    int q [$];
    begin
      arr[0] = x; q.push_back(y);
      f = arr[0] + q[0];
    end
  endfunction
  int r;
  initial r = f(1, 2);
endmodule
