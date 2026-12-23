package pk;
  function automatic logic [7:0] f(input int x);
    f = x + 1;
  endfunction
endpackage
module dut(output logic [7:0] y);
  localparam P = pk::f(3);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
