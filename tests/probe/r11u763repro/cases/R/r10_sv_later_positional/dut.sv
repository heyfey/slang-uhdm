package p;
  function int rc(string regex);
    return re_comp(regex, 0);
  endfunction
  function int re_comp(string re, bit deglob);
    return re.len();
  endfunction
endpackage
module top;
endmodule
