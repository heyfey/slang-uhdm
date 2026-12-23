// select and member Lhs in a function used for a parameter
module dut(output logic [7:0] y);
  function automatic logic [7:0] f(input int i);
    logic [7:0] b;
    b = '0;
    b[3:0] = '1;
    return b;
  endfunction
  localparam logic [7:0] Q = f(2);
  assign y = Q;
endmodule
