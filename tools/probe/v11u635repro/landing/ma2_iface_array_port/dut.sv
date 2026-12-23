interface fi;
  logic [1:0] v;
  function automatic logic g(logic c);
    return v[c];
  endfunction
endinterface
module c(fi a[2], output logic o);
  always_comb o = a[1].g(0);
endmodule
module top(output logic o);
  fi a[2]();
  c u(a, o);
endmodule
