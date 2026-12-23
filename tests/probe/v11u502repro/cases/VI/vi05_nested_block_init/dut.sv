// v11u502 VI: a tf-item initialised local beside initialised locals of nested begin blocks.
module top;
  function int f;
    int t = 5;
    begin
      begin
        int z = 4;
        t = t + z;
      end
      begin : inner
        int w = 1;
        t = t + w;
      end
      f = t;
    end
  endfunction
  int r;
  initial r = f();
endmodule
