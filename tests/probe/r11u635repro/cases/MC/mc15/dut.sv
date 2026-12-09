interface fi;
  logic [1:0] v;
  function automatic logic g(logic c);
    return v[c];
  endfunction
endinterface
module top(output logic o);
  fi a[2]();
  always_comb begin
    o = a[1].g(0) | a[0].g(1);
  end
endmodule
