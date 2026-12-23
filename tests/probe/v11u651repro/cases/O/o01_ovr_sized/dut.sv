module sub #(parameter int unsigned P = fw(1)) (output logic [31:0] o);
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  assign o = P;
endmodule
module top(output logic [31:0] o, output logic [31:0] q);
  sub #(.P(32'd7)) a (.o(o));
  sub b (.o(q));
endmodule
