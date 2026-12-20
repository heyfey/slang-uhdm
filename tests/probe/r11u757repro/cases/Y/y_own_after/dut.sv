package pk;
  function automatic logic fa(logic v);
    return ~v;
  endfunction
  function automatic logic fb(logic v);
    return v;
  endfunction
endpackage
module m (input logic i, output logic o);
  import pk::fa;
  import pk::fb;
  assign o = fa(i) ^ fb(i) ^ own(i);
  function automatic logic own(logic v);
    return v;
  endfunction
endmodule
module top (input logic i, output logic o);
  if (0) begin : g
    m u(.i(i), .o(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
