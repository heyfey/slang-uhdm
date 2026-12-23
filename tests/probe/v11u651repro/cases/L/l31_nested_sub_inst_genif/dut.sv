module sub(output logic [31:0] o);
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  localparam int unsigned P = fw(1);
  assign o = P;
endmodule
module top(output logic [31:0] o);
  if (1) begin : g
    sub u (.o(o));
  end
endmodule
