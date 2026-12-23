package p;
  function chandle rc(string regex);
    return re_comp(regex, 0);
  endfunction
  import "DPI-C" function chandle re_comp(string re, bit deglob);
endpackage
module top;
  chandle h;
  initial h = p::rc("a");
endmodule
