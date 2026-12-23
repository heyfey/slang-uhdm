module top(output logic [31:0] y);
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
  wire [31:0] w;
  assign w = f(1);
  assign y = w;
endmodule
