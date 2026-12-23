package pk;
  function automatic logic [4:0] f(input int x);
    return x + 7;
  endfunction
endpackage
module dut(output logic [7:0] y);
  import pk::*;
  localparam P = f(3);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
