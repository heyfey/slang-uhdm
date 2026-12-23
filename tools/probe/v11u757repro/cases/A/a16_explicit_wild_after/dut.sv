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
  import pk::fb;
  function automatic logic own(logic v);
    return v;
  endfunction
  import pk::*;
  assign o = fa(i) ^ fb(i) ^ own(i);
endmodule

module top (input logic i, output logic o);
  if (0) begin : g
    m u(.i(i), .o(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
