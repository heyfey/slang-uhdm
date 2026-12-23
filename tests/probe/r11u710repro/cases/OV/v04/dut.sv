module sub #(parameter logic [2:0] P = 0) (output logic [2:0] y);
  logic [2:0] z;
  assign z = P;
  assign y = z;
endmodule
module dut(output logic [2:0] y);
  function automatic [2:0] F(input [2:0] d);
    F = 0;
    F[0] = d[0];
  endfunction
  localparam logic [2:0] C = F(3'b101);
  sub #(.P(C)) u (.y);
endmodule
