package p;
  int a[$];
  int b[$];
  function automatic void check();
    foreach (a[i]) begin
      foreach (b[i]) begin
        b[i] = 0;
      end
    end
  endfunction
endpackage
module top;
  initial p::check();
endmodule
