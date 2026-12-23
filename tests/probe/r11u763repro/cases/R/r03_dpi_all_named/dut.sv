package p;
  import "DPI-C" function chandle re_comp(string re, bit deglob);
  function chandle rc(string regex);
    return re_comp(.re(regex), .deglob(0));
  endfunction
endpackage
module top;
  chandle h;
  initial h = p::rc("a");
endmodule
