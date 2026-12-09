interface fi;
  logic [1:0] v;
  function automatic logic g(logic c);
    return v[c];
  endfunction
endinterface
module sw(fi p[2], output logic [1:0] o);
  for (genvar i = 0; i < 2; i++) begin : g0
    always_comb o[i] = p[i].g(0);
  end
endmodule
module top(output logic [1:0] o);
  fi a[2]();
  sw u(.p(a), .o(o));
endmodule
