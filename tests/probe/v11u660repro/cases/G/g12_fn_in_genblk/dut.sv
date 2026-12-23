module top(output logic [31:0] y);
  if (1) begin : g
  function automatic int f(input int a, input int b);
    return a - b;
  endfunction
    assign y = f(1, 3);
  end
endmodule
