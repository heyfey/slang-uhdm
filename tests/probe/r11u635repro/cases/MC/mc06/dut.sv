interface fi;
  logic [1:0] v;
  function automatic logic g(logic c);
    return v[c];
  endfunction
endinterface
module sw(fi p, output logic o);
  always_comb o = p.g(0);
endmodule
module top(output logic o);
  fi a();
  sw u(.p(a), .o(o));
endmodule
