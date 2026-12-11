module sub #(parameter int unsigned Q = 0) (output logic [31:0] o);
  assign o = Q;
endmodule
module top(output logic [31:0] o, output logic [31:0] q);
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  localparam int unsigned P = fw(1);
  assign o = P;
  sub #(.Q(P)) u (.o(q));
endmodule
