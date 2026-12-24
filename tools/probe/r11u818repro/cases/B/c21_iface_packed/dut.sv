interface ifc;
  logic [7:0] vals;
  function automatic int g;
    int vals[$];
    int n;
    foreach (vals[i]) n += vals[i];
    return n;
  endfunction
endinterface
module top;
  ifc u();
  int r;
  initial r = u.g();
endmodule
