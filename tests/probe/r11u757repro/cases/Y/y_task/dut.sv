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
  import pk::tk;
  import pk::fa;
  task automatic owntk(output logic v);
    v = 1'b1;
  endtask
  logic r;
  always_comb begin
    tk(r);
    owntk(r);
  end
  assign o = fa(r);
endmodule
module top (input logic i, output logic o);
  if (0) begin : g
    m u(.i(i), .o(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
