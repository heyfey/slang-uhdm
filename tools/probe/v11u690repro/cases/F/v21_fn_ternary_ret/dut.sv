module top (output logic o [3]);
  function automatic bit f(int a);
    return (a == 2) ? 1'b1 : 1'b0;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit H = f(i);
    assign o[i] = H;
  end
endmodule
