interface fi;
  logic [1:0] v;
  function automatic logic g(logic c);
    return v[c];
  endfunction
endinterface
module top(output logic [1:0] o);
  fi a[2]();
  always_comb o = a[0].v;
endmodule
