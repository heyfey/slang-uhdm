package p;
  import "DPI-C" function bit ds(string re, output string r);
  function string f(string re);
    string retval;
    bit s;
    s = ds(re, retval);
    return retval;
  endfunction
  function bit g(string e);
    return (f(e) == "");
  endfunction
endpackage
