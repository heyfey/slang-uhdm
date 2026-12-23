package p;
  function bit h(string re, output int r); r = 1; return 1; endfunction
  function int f(string re);
    int retval;
    bit s;
    s = h(re, retval);
    return retval;
  endfunction
  function bit g(string e);
    return (f(e) == 0);
  endfunction
endpackage
