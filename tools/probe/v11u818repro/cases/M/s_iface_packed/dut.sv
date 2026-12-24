interface ifc;
  logic [5:0] vals;
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  int r;
endinterface
module top;
  ifc u ();
  int q;
  initial q = u.f();
endmodule
