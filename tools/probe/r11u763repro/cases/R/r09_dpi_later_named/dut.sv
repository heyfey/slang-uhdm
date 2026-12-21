package p;
  function chandle rc(string regex);
    return re_comp(regex, .deglob(0));
  endfunction
  import "DPI-C" function chandle re_comp(string re, bit deglob);
endpackage
module top;
endmodule
