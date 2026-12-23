package p;
  function int re_comp(string re, bit deglob);
    return re.len();
  endfunction
  function int rc(string regex);
    return re_comp(regex, .deglob(0));
  endfunction
endpackage
module top;
  int h;
  initial h = p::rc("a");
endmodule
