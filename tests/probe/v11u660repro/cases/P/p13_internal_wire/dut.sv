module top(output logic [31:0] y);
  function automatic int f(input int a, input int b);
    return a - b;
  endfunction
  wire [31:0] w;
  assign y = w;
  assign w = f(1, 3);
endmodule
