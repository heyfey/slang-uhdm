module top(output logic [31:0] o [3]);
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  localparam int unsigned P = fw('h5);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = P;
  end
endmodule
