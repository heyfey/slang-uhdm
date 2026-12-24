package pk;
  function automatic int f();
    int data [4];
    int s = 0;
    foreach (data[k]) s = s + k;
    begin
      int k;
      k = 1;
      s = s + k;
    end

    return s;
  endfunction
endpackage
module top;
  int r;
  initial r = pk::f();
endmodule
