interface fi;
  logic [1:0] v;
  function automatic logic g(logic c);
    return v[c];
  endfunction
endinterface
module top(output logic o);
  fi a[2]();
  always_comb begin
    o = 1'b0;
    if (a[1].g(0)) o = 1'b1;
  end
endmodule
