package pk;
  function automatic logic fa(logic v);
    return ~v;
  endfunction
  function automatic logic fb(logic v);
    return v;
  endfunction
  task automatic tk(output logic v);
    v = 1'b0;
  endtask
endpackage

module m (input logic i, output logic o);
  import pk::fa;
  function automatic logic own(logic v);
    return v;
  endfunction
  assign o = fa(i) ^ own(i);
endmodule

module top (input logic [2:0] i, output logic [2:0] o);
  for (genvar k = 0; k < 3; k++) begin : gf
    m u(.i(i[k]), .o(o[k]));
  end
endmodule
