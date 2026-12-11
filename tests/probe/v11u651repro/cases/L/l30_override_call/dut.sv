module sub #(parameter int unsigned P = 1) (output logic [31:0] o);
  assign o = P;
endmodule
module top(output logic [31:0] o);
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  sub #(.P(fw(3))) u (.o(o));
endmodule
