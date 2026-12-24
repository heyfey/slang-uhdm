interface ifc;
  function automatic int f();
    int data [4];
    int s = 0;
    int k;
    foreach (data[k]) s = s + k;
    return s;
  endfunction
endinterface
module top;
  ifc i ();
  int r;
  initial r = i.f();
endmodule
