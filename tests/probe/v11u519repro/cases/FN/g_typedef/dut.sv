module dut(input logic [7:0] a, output logic [7:0] y);
  typedef logic [5:0] cnt_t;
  function automatic cnt_t f(input logic [7:0] x);
    f = 6'd0;
    for (int i = 0; i < 8; i++)
      f = f + x[i];
  endfunction
  localparam cnt_t P = f(8'hF0);
  assign y = f(a) + P;
endmodule
