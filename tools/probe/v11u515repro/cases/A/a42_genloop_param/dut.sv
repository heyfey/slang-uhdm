module dut(output logic [7:0] y [2]);
  function automatic logic [5:0] f(input int x);
    f = x + 1;
  endfunction
  for (genvar k = 0; k < 2; k++) begin : g
    localparam P = f(k);
    if (P != 0) begin : g_y
      assign y[k] = 1;
    end
  end
endmodule
