module dut(output logic [7:0] y);
  function automatic logic [7:0] f(input int x);
    f = x + 1;
  endfunction
  localparam P = f(3);
  logic [7:0] v;
  assign v = P;
  assign y = v;
endmodule
