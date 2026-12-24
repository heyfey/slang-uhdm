module leaf #(parameter int N = 2) (output int r);
  int vals [N];
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  initial r = f();
endmodule
module top;
  int r0, r1;
  leaf #(2) u0 (r0);
  leaf #(5) u1 (r1);
endmodule
