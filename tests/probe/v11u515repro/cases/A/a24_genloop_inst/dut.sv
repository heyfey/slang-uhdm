module child(output logic [7:0] y);
  function automatic logic [5:0] f(input int x);
    f = x + 1;
  endfunction
  localparam P = f(3);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
module dut(output logic [7:0] y [2]);
  for (genvar k = 0; k < 2; k++) begin : g
    child c(.y(y[k]));
  end
endmodule
