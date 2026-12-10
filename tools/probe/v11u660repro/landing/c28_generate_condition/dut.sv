module top(output logic [31:0] o);
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  if (f(1) == 4) begin : g
    assign o = 32'd1;
  end else begin : g
    assign o = 32'd0;
  end
endmodule
