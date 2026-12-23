module top;
  int a[4];
  int b[4];
  function automatic void check();
    foreach (a[i]) begin
      foreach (b[i]) begin
        b[i] = 0;
      end
    end
  endfunction
  initial check();
endmodule
