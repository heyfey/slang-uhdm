interface ifc;
  int o;
  function automatic int get();
    int a [2] = '{0, 1};
    return a[1];
  endfunction
  assign o = get();
endinterface
module top(output int o);
  ifc i();
  assign o = i.o;
endmodule
