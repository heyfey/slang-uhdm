module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic int f(input int x);
    return x * 2;
  endfunction
  localparam int P = f(3) + 1;
  assign y = P + a;
endmodule
