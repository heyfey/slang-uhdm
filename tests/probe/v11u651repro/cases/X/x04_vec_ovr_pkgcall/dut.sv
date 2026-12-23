package pk;
  function automatic logic [7:0] fv(logic [7:0] f);
    return f + 8'd3;
  endfunction
endpackage
module sub #(parameter logic [7:0] P = pk::fv(8'd1)) (output logic [7:0] o);
  assign o = P;
endmodule
module top(output logic [7:0] o, output logic [7:0] q);
  sub #(.P(pk::fv(8'd5))) a (.o(o));
  sub b (.o(q));
endmodule
