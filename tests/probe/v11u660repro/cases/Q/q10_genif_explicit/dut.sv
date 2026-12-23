module top(output logic [31:0] y);
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
  if (1) begin : g
    assign y = f(1, 2);
  end
endmodule
