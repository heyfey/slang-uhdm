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
  import "DPI-C" function int c_f(input int a);
  function automatic logic own(logic v);
    return v;
  endfunction
  assign o = fa(i) ^ own(i);
endmodule

module top (input logic i, output logic o);
  m u(.i(i), .o(o));
endmodule
