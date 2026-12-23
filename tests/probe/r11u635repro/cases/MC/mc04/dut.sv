interface fi;
  logic [1:0] v;
  function automatic logic g(logic c);
    return v[c];
  endfunction
endinterface
module top(output logic o);
  fi a();
  always_comb o = a.g(0);
endmodule
