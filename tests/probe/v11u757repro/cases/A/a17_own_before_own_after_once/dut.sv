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
  function automatic logic own(logic v);
    return v;
  endfunction
  import pk::fa;
  function automatic logic own2(logic v);
    return v;
  endfunction
  assign o = fa(i) ^ own(i) ^ own2(i);
endmodule

module top (input logic i, output logic o);
  m u(.i(i), .o(o));
endmodule
