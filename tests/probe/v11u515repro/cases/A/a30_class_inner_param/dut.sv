module dut(output logic [7:0] y);
  function automatic logic [5:0] f(input int x);
    return x + 1;
  endfunction
  class K;
    localparam P = f(3);
    int m = P;
  endclass
  localparam P = f(4);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
