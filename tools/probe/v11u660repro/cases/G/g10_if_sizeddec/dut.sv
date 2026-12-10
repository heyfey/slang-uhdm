module top(output logic [31:0] y [3]);
  function automatic int f(input int a, input int b);
    return a + b;
  endfunction
  if (1) begin : g
    assign y[0] = f(8'd1, 3);
  end
  else begin : h
    assign y[0] = 0;
  end
endmodule
