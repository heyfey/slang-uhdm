module dut(output logic [7:0] y);
  function automatic logic signed [7:0] f(input int x);
    logic signed [7:0] t;
    t = x + 4;
    return t;
  endfunction
  localparam P = f(3);
  assign y = P;
endmodule
