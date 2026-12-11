module sub #(parameter logic [7:0] P = fv(8'd1)) (output logic [7:0] o);
  function automatic logic [7:0] fv(logic [7:0] f);
    return f + 8'd3;
  endfunction
  assign o = P;
endmodule
module top(output logic [7:0] o, output logic [7:0] q);
  sub #(.P(8'd9)) a (.o(o));
  sub b (.o(q));
endmodule
