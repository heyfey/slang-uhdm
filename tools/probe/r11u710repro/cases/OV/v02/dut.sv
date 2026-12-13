module sub #(parameter logic [2:0] P = 0) (output logic [2:0] y);
  assign y = P;
endmodule
module dut(output logic [2:0] y);
  function automatic [2:0] F(input [2:0] d);
    F = 0;
    F[0] = d[0];
  endfunction
  sub #(.P(F(3'b101))) u (.y);
endmodule
