interface fi;
  logic [1:0] v;
  function automatic logic g(logic c);
    return v[c];
  endfunction
endinterface
module top(output logic [1:0] o);
  fi a[2]();
  for (genvar i = 0; i < 2; i++) begin : g0
    assign o[i] = a[i].g(0);
  end
endmodule
