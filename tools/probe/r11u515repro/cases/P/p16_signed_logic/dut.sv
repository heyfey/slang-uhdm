module dut(output logic [3:0] y);
  function automatic logic signed [3:0] f(input int x);
    f = x - 1;
  endfunction
  localparam P = f(0);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
