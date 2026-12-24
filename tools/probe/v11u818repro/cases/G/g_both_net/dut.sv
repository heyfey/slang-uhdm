module top;
  if (1) begin : g
  wire [5:0] vals;
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  end
  int r;
  initial r = g.f();
endmodule
