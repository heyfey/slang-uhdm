module top;
  if (1) begin : g
  function automatic int f();
    int data [4];
    int s = 0;
    int k;
    foreach (data[k]) s = s + k;
    return s;
  endfunction
  end
  int r;
  initial r = g.f();
endmodule
