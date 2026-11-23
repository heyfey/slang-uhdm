module dut(output logic [3:0] y);
  function automatic bit [3:0] f(input int x);
    return x + 1;
  endfunction
  localparam logic [3:0] P = f(3);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
