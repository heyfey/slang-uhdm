module child(output logic [7:0] y);
  function automatic logic [7:0] f(input int x);
    f = x + 1;
  endfunction
  localparam P = f(3);
  wire [7:0] w;
  assign w = P;
  assign y = w;
endmodule
module dut(output logic [7:0] y);
  child c(.y(y));
endmodule
