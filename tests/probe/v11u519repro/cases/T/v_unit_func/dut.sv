function automatic int f(input int x);
  return x + 1;
endfunction
module dut(output logic [7:0] y);
  localparam int P = f(3);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
