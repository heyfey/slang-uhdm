interface fi;
  logic [1:0] v;
  function automatic logic g(logic c);
    return v[c];
  endfunction
endinterface
module top(output logic o);
  fi a[2]();
  localparam int K = 1;
  always_comb o = a[K].g(0);
endmodule
