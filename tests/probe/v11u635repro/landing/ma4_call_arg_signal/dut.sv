interface fi;
  logic [1:0] v;
  function automatic logic g(logic c);
    return v[c];
  endfunction
endinterface
module top(input logic s, output logic o);
  fi a[2]();
  always_comb o = a[0].g(s);
endmodule
