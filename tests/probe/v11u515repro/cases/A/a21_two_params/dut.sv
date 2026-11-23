module dut(output logic [7:0] y);
  function automatic logic [7:0] f(input int x);
    f = x + 1;
  endfunction
  localparam P = f(3);
  localparam Q = f(9);
  if (P != Q) begin : g_y
    assign y = 1;
  end
endmodule
