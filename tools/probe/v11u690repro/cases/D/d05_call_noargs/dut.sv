module top (output logic [31:0] o [3]);
  function automatic int f();
    return 7;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam int L = f();
    assign o[i] = L + i;
  end
endmodule
