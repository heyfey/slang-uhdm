module dut (output logic [1:0] y);
  function automatic bit is_two(int n);
    return n == 2;
  endfunction
  for (genvar i = 0; i < 2; ++i) begin : g
    localparam bit L = is_two(i);
    assign y[i] = L;
  end
endmodule
