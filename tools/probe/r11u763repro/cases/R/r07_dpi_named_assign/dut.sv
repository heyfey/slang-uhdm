package p;
  import "DPI-C" function chandle re_comp(string re, bit deglob);
  function chandle rc(string regex);
    chandle c;
    c = re_comp(regex, .deglob(0));
    return c;
  endfunction
endpackage
module top;
endmodule
