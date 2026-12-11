module sub #(parameter int unsigned P = fw(1)) (output logic [31:0] o);
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  assign o = P;
endmodule
module top(output logic [31:0] o);
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  localparam int unsigned R = fw(4);
  sub #(.P(R)) a (.o(o));
endmodule
