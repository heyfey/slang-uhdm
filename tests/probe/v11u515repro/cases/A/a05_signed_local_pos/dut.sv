module dut(output logic [7:0] y);
  function automatic logic signed [7:0] f(input int x);
    logic signed [7:0] t;
    t = x + 4;
    return t;
  endfunction
  localparam P = f(3);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
