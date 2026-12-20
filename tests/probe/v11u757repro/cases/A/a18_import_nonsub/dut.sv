package pk;
  parameter logic P = 1'b1;
  function automatic logic fa(logic v);
    return ~v;
  endfunction
endpackage

module m (input logic i, output logic o);
  import pk::P;
  import pk::fa;
  function automatic logic own(logic v);
    return v;
  endfunction
  assign o = fa(i) ^ own(i) ^ P;
endmodule

module top (input logic i, output logic o);
  if (0) begin : g
    m u(.i(i), .o(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
