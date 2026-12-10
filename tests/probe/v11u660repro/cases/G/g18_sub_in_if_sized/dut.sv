module sub(output logic [31:0] y);
  function automatic int f(input int a, input int b);
    return a + b;
  endfunction
  assign y = f(8'd1, 3);
endmodule
module top(output logic [31:0] y);
  if (1) begin : g
    sub u(.y(y));
  end
endmodule
