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

module top (input logic i, output logic o, output logic o2);
  m u(.i(i), .o(o));
  m u2(.i(i), .o(o2));
endmodule
