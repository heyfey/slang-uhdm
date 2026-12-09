interface fi;
  logic [1:0] v;
  function automatic logic g(logic c);
    return v[c];
  endfunction
endinterface
module c(output logic o);
  fi a[2]();
  always_comb o = a[0].g(0);
endmodule
module top(output logic o, p);
  c u0(o);
  c u1(p);
endmodule
