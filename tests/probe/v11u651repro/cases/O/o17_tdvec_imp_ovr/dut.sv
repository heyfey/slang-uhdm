package pk;
  typedef logic [7:0] b_t;
  function automatic logic [7:0] fv(logic [7:0] f);
    return f + 8'd3;
  endfunction
endpackage
module sub import pk::*; #(parameter b_t P = fv(8'd1)) (output logic [7:0] o);
  assign o = P;
endmodule
module top(output logic [7:0] o, output logic [7:0] q);
  sub #(.P(8'd4)) a (.o(o));
  sub b (.o(q));
endmodule
