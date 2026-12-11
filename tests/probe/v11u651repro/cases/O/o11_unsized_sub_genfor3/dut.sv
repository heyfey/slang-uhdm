module sub(output logic [31:0] o);
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  localparam int unsigned P = fw('h5);
  assign o = P;
endmodule
module top(output logic [31:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u (.o(o[i]));
  end
endmodule
