module sub #(parameter int unsigned P = 2) (output logic [31:0] o);
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  localparam int unsigned Q = fw(P);
  assign o = Q;
endmodule
module top(output logic [31:0] o, output logic [31:0] q);
  sub #(.P(7)) u (.o(o));
  sub v (.o(q));
endmodule
