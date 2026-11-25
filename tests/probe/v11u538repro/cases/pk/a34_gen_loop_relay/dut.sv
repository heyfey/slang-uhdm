package p;
  parameter logic [3:0] A [2] = '{4'h1, 4'h2};
endpackage
module sub #(parameter logic [3:0] P [2] = '{4'h0, 4'h0}) (output logic [3:0] y);
  assign y = P[0] ^ P[1];
endmodule
module dut #(parameter logic [3:0] Q [2] = p::A) (output logic [3:0] y [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    sub #(.P(Q)) u (.y(y[i]));
  end
endmodule
