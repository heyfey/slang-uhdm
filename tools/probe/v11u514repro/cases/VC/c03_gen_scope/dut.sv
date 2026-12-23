module top(output logic [7:0] o);
  function automatic int f(int x);
    return x + 1;
  endfunction
  if (1) begin : g
    localparam L = f(4);
    assign o = L;
  end
endmodule
