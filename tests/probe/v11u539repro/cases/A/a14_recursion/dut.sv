// recursive function with literal actual
module dut (output [7:0] y);
  function automatic logic [7:0] fact(input [7:0] n);
    if (n <= 1) return 8'd1;
    return n * fact(n - 8'd1);
  endfunction
  assign y = fact(8'd4);
endmodule
