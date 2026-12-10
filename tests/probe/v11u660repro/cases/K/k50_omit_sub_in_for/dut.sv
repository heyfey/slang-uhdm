module sub(output logic [31:0] y);
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
  assign y = f(1);
endmodule
module top(output logic [31:0] y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(.y(y[i]));
  end
endmodule
