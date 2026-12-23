package p;
  function chandle rc(string regex);
    chandle c;
    c = re_comp(regex, 0);
    return c;
  endfunction
  import "DPI-C" function chandle re_comp(string re, bit deglob);
endpackage
module top;
endmodule
