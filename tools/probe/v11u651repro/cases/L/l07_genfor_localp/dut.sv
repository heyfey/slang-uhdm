module top(output logic [31:0] o [3]);
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    localparam int unsigned P = fw(i);
    assign o[i] = P;
  end
endmodule
