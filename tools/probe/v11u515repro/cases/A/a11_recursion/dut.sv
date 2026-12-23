module dut(output logic [7:0] y);
  function automatic logic [11:0] fact(input int x);
    if (x <= 1) return 1;
    return x * fact(x - 1);
  endfunction
  localparam P = fact(4);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
