module top (output logic o [3]);
  function automatic bit f(int a);
    f = a > 0;
    if (a == 1) return a < 1;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit H = f(i);
    assign o[i] = H;
  end
endmodule
