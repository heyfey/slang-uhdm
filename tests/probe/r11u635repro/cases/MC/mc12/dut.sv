interface fi;
  logic [1:0] v;
  function automatic logic g(logic c);
    return v[c];
  endfunction
endinterface
module top(output logic [1:0] o);
  fi a[2]();
  for (genvar i = 0; i < 2; i++) begin : g0
    always_comb o[i] = a[i].v[0];
  end
endmodule
