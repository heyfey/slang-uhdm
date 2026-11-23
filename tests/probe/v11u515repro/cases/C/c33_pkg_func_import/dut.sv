package pk;
  function automatic logic [4:0] f(input int x);
    return x + 7;
  endfunction
endpackage
module dut(output logic [7:0] y);
  import pk::*;
  localparam P = f(3);
  assign y = P;
endmodule
