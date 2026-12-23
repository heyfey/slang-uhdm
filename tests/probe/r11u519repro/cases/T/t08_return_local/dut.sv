module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic int f(input int x);
    logic [3:0] t;
    t = x + 1;
    return t;
  endfunction
  localparam int P = f(3);
  assign y = P + a;
endmodule
