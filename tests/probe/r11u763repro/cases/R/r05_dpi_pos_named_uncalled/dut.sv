package p;
  import "DPI-C" function chandle re_comp(string re, bit deglob);
  function chandle rc(string regex);
    return re_comp(regex, .deglob(0));
  endfunction
endpackage
module top;
endmodule
