typedef logic [5:0] w_t;
module dut(output logic [7:0] y);
  function automatic w_t f(input int x);
    f = x + 1;
  endfunction
  localparam P = f(3);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
