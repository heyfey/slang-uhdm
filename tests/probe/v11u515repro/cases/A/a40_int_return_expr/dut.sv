module dut(output logic [7:0] y);
  function automatic int f(input int x);
    return x * 2;
  endfunction
  localparam P = f(3);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
