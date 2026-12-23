module dut(output logic [7:0] y);
  function automatic logic [7:0] f(input int x);
    f = x + 1;
  endfunction
  if (1) begin : g
    localparam P = f(3);
    if (P != 0) begin : g_y
      assign y = 1;
    end
  end
endmodule
