module dut(output logic [7:0] y);
  function automatic int f(input int x);
    return x * 3;
  endfunction
  if (1) begin : g
    localparam int P = f(2);
    assign y = 8'd1;
  end
endmodule
