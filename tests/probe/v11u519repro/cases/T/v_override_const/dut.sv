module c #(parameter int P = 1) (output logic [7:0] y);
  assign y = 8'd1;
endmodule
module m(output logic [7:0] y);
  function automatic int f(input int x);
    return x * 2;
  endfunction
  localparam int Q = f(3);
  c #(.P(Q)) u (.y(y));
endmodule
module dut(output logic [7:0] y);
  m k(.y(y));
endmodule
