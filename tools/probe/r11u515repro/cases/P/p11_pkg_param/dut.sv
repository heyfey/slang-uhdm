package pk;
  function automatic logic [7:0] f(input int x);
    f = x + 1;
  endfunction
  localparam P = f(3);
endpackage
module dut(output logic [7:0] y);
  if (pk::P != 0) begin : g_y
    assign y = 1;
  end
endmodule
