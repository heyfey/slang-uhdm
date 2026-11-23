module dut(output logic [7:0] y);
  function automatic logic [3:0] g(input int x);
    return x + 1;
  endfunction
  function automatic logic [6:0] f(input int x);
    f = g(x) + 2;
  endfunction
  localparam P = f(3);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
