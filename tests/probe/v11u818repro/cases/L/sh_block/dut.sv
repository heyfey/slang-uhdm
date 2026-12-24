package pk;
  function automatic int f();
    int data [4];
    int s = 0;
    begin
      int k;
      foreach (data[k]) s = s + k;
    end

    return s;
  endfunction
endpackage
module top;
  int r;
  initial r = pk::f();
endmodule
