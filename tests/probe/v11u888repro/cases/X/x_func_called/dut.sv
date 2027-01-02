module t;
  function int fn(input int v);
    return v;
  endfunction
  export "DPI-C" function fn;
  int y;
  initial y = fn(3);
endmodule
