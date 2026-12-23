module dut(output logic [7:0] y);
  function automatic logic [9:0] f(input int x);
    f = 0;
    for (int i = 0; i < x; i++) f = f + i;
  endfunction
  localparam P = f(4);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
