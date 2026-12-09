interface fi;
  logic [1:0] v;
  function automatic logic g(logic c);
    return v[c];
  endfunction
endinterface
module top(output logic o);
  fi a[2]();
  logic t;
  initial t = a[1].g(1);
  assign o = t;
endmodule
