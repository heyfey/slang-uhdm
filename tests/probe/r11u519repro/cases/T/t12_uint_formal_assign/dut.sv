module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic int unsigned f(int unsigned n);
    f = 0;
    for (int i = 0; i < n; i++) f = f + 2;
  endfunction
  localparam int unsigned P = f(3);
  assign y = P + a;
endmodule
