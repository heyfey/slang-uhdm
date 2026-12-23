module dut(output logic [7:0] y);
  function automatic int f(input int x);
    return x + 1;
  endfunction
  localparam int P = f(3);
  localparam byte Q = f(3);
  localparam int R = P + Q;
  if (R != 0) begin : g_y
    assign y = 1;
  end
endmodule
