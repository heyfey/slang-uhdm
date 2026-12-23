module top(output logic [31:0] o [3]);
  function automatic int f(int a);
    return a + 3;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    localparam logic [7:0] P = f(i);
    assign o[i] = P;
  end
endmodule
