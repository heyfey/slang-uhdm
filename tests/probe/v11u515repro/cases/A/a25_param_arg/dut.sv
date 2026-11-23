module dut #(parameter W = 5)(output logic [7:0] y);
  function automatic logic [7:0] f(input int x);
    f = x * 2;
  endfunction
  localparam P = f(W + 1);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
