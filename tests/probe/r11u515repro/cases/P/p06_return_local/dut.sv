module dut(output logic [7:0] y);
  function automatic logic [7:0] f(input int x);
    logic [3:0] t;
    t = x + 1;
    return t;
  endfunction
  localparam P = f(3);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
