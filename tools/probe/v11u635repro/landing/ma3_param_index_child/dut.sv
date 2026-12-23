interface fi;
  logic [1:0] v;
  function automatic logic g(logic c);
    return v[c];
  endfunction
endinterface
module c #(parameter int K = 0) (output logic o);
  fi a[2]();
  always_comb o = a[K].g(0);
endmodule
module top(output logic o, p);
  c #(.K(0)) u0(o);
  c #(.K(1)) u1(p);
endmodule
