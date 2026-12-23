interface ifc(output int o);
  function automatic int pick(int k);
    if (k > 1) return 7;
    return 5;
  endfunction
  assign o = pick(2);
endinterface
module top(output int o);
  ifc u(.o(o));
endmodule
