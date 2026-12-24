module leaf (output int r);
  int vals [4];
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  initial r = f();
endmodule
module top;
  int r [3];
  for (genvar g = 0; g < 3; g++) begin : gl
    leaf u (r[g]);
  end
endmodule
