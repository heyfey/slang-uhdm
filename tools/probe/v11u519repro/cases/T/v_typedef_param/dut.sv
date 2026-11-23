module dut(output logic [7:0] y);
  typedef logic [7:0] w_t;
  function automatic w_t f(input int x);
    return x + 1;
  endfunction
  localparam w_t P = f(3);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
