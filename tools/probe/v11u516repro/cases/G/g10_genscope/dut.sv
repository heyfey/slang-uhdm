module dut(output int y);
  function automatic logic [5:0] f(input int v);
    return v + 1;
  endfunction
  if (1) begin : g
    localparam P = f(3);
  end
  assign y = 0;
endmodule
