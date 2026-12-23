module top (output logic o [3]);
  function automatic int g2(int a);
    return a * 2;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit H = g2(i) == 2;
    assign o[i] = H;
  end
endmodule
